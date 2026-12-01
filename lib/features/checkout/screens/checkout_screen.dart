import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import '../../../core/theme/theme_colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uuid/uuid.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/route_names.dart';
import '../../../core/services/geocoding_service.dart';
import '../../../core/services/location_service.dart';
import '../../../core/utils/app_logger.dart';
import '../../../core/utils/delivery_eta.dart';
import '../../../core/utils/distance_calculator.dart';
import '../../../core/utils/saved_addresses.dart';
import '../../../data/models/user_model.dart';
import '../../../data/repositories/auth_repository_provider.dart';
import '../../../domain/entities/address_entity.dart';
import '../../../domain/entities/order_entity.dart';
import '../../../domain/entities/order_item_entity.dart';
import '../../../domain/exceptions/domain_exceptions.dart';
import '../../../domain/usecases/delivery/calculate_delivery_charge_usecase.dart';
import '../../../domain/value_objects/money.dart';
import '../../../shared/widgets/address_form_fields.dart';
import '../../../shared/widgets/animated_money_row.dart';
import '../../../shared/widgets/press_scale.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/summary_row.dart';
import '../../../l10n/app_localizations.dart';
import '../../admin/controllers/admin_delivery_config_controller.dart';
import '../../auth/controllers/auth_controller.dart';
import '../../auth/controllers/auth_state.dart';
import '../../cart/controllers/cart_controller.dart';
import '../../cart/controllers/coupon_controller.dart';
import '../controllers/checkout_controller.dart';

class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({super.key});

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _streetController = TextEditingController();
  final _cityController = TextEditingController();
  final _pincodeController = TextEditingController();
  final _addressLabelController = TextEditingController();
  bool _prefilled = false;
  double? _latitude;
  double? _longitude;
  String? _resolvedAddress;
  bool _isLocating = false;
  bool _saveAddress = false;
  PaymentMethod _paymentMethod = PaymentMethod.cod;

  /// True from the tap until the order call returns — the controller's own
  /// loading state only starts after the profile save below, which left a
  /// window where a second tap placed a second order.
  bool _placing = false;

  @override
  void dispose() {
    _streetController.dispose();
    _cityController.dispose();
    _pincodeController.dispose();
    _addressLabelController.dispose();
    super.dispose();
  }

  void _prefillAddress(AddressEntity? address) {
    if (_prefilled || address == null) return;
    _applyAddress(address);
    _prefilled = true;
  }

  /// Loads an address's fields into the form controllers — used both for
  /// the one-time prefill above and for a retailer explicitly tapping a
  /// saved-address chip to switch the form to a different saved address.
  void _applyAddress(AddressEntity address) {
    _streetController.text = address.street;
    _cityController.text = address.city;
    _pincodeController.text = address.pincode;
    _latitude = address.latitude;
    _longitude = address.longitude;
    _resolvedAddress = address.formattedAddress;
  }

  Future<void> _useCurrentLocation() async {
    setState(() => _isLocating = true);
    final position = await ref
        .read(locationServiceProvider)
        .getCurrentPosition();
    if (!mounted) return;
    if (position == null) {
      setState(() => _isLocating = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.checkoutLocationError),
            backgroundColor: AppColors.error,
          ),
        );
      }
      return;
    }

    final resolved = await ref
        .read(geocodingServiceProvider)
        .reverseGeocode(
          latitude: position.latitude,
          longitude: position.longitude,
        );
    if (!mounted) return;
    setState(() {
      _isLocating = false;
      _latitude = position.latitude;
      _longitude = position.longitude;
      if (resolved != null) {
        _resolvedAddress = resolved.formattedAddress;
        if (_streetController.text.trim().isEmpty && resolved.street != null) {
          _streetController.text = resolved.street!;
        }
        if (_cityController.text.trim().isEmpty && resolved.city != null) {
          _cityController.text = resolved.city!;
        }
        if (_pincodeController.text.trim().isEmpty &&
            resolved.pincode != null) {
          _pincodeController.text = resolved.pincode!;
        }
      }
    });
  }

  AddressEntity _currentAddress() => AddressEntity(
    street: _streetController.text.trim(),
    city: _cityController.text.trim(),
    pincode: _pincodeController.text.trim(),
    latitude: _latitude,
    longitude: _longitude,
    formattedAddress: _resolvedAddress,
  );

  Future<void> _placeOrder() async {
    if (_placing || !_formKey.currentState!.validate()) return;

    final authState = ref.read(authControllerProvider);
    if (authState is! AuthenticatedCustomer) return;
    final user = authState.user;
    setState(() => _placing = true);
    try {
      await _submitOrder(user);
    } finally {
      if (mounted) setState(() => _placing = false);
    }
  }

  Future<void> _submitOrder(UserModel user) async {
    final address = _currentAddress();

    // Persist the address to the profile too, so it's pre-filled next time.
    // If the retailer opted to save it as a named saved address, merge it
    // into their list too (dedupes against an existing match, see
    // mergeSavedAddress) — the label field is required by the form's own
    // validator whenever the toggle is on, so it's never empty here.
    // Not awaited: offline, a Firestore write's future never completes, which
    // left Place Order spinning forever. The order carries its own address.
    final label = _addressLabelController.text.trim();
    unawaited(
      ref
          .read(authRepositoryProvider)
          .updateProfile(
            uid: user.uid,
            address: address,
            savedAddresses: _saveAddress
                ? mergeSavedAddress(user.savedAddresses, address, label)
                : null,
          )
          .then<void>(
            (_) {},
            onError: (Object e) =>
                logWarning('CheckoutScreen: saving the address failed', e),
          ),
    );

    final config = ref.read(deliveryConfigProvider).valueOrNull;
    final cart = ref.read(cartControllerProvider);
    final coupon = ref.read(couponControllerProvider).coupon;
    final discount = coupon?.discountFor(cart.subtotal);
    // A coupon whose minimum the cart no longer meets gives nothing, so it
    // isn't recorded on the order either.
    final applied = discount != null && discount.amount > 0;
    final order = OrderEntity(
      id: const Uuid().v4(),
      userId: user.uid,
      shopName: user.businessName,
      items: cart.items
          .map(
            (i) => OrderItemEntity(
              productId: i.productId,
              name: i.name,
              qty: i.qty,
              // For a weighed line this is the ₹/kg its band earned, so the
              // invoice shows the rate actually charged.
              unitPrice: i.isWeighed ? Money(i.ratePerKg!) : i.unitPrice,
              unit: i.unit,
              lineTotal: i.totalPrice,
            ),
          )
          .toList(),
      subtotal: cart.subtotal,
      deliveryCharge: resolveDeliveryCharge(address: address, config: config),
      paymentMethod: _paymentMethod,
      paymentStatus: PaymentStatus.pending,
      orderStatus: OrderStatus.pending,
      deliveryAddress: address,
      createdAt: DateTime.now(),
      couponCode: applied ? coupon!.code : null,
      discount: applied ? discount : null,
    );

    await ref.read(checkoutControllerProvider.notifier).placeOrder(order);
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final cart = ref.watch(cartControllerProvider);
    final checkoutState = ref.watch(checkoutControllerProvider);

    if (authState is AuthenticatedCustomer) {
      _prefillAddress(authState.user.address);
    }

    ref.listen<AsyncValue<String?>>(checkoutControllerProvider, (
      previous,
      next,
    ) {
      next.whenOrNull(
        data: (orderId) {
          if (orderId == null) return;
          // COD goes straight to the success screen; UPI stops at the
          // payment screen first (PRD §7: "Order placed → UPI payment
          // screen shown → ... → Admin confirms order").
          // Applied to this order already (see _placeOrder) — reset so a
          // fresh cart doesn't inherit it into an unrelated future order.
          ref.read(couponControllerProvider.notifier).remove();
          if (_paymentMethod == PaymentMethod.upi) {
            context.pushReplacement(RouteNames.upiPaymentPath(orderId));
          } else {
            context.pushReplacement(RouteNames.orderSuccessPath(orderId));
          }
        },
        error: (error, stack) {
          final l10n = AppLocalizations.of(context)!;
          final message = switch (error) {
            InsufficientStockException(:final productName, :final available) =>
              available == null
                  ? l10n.checkoutItemUnavailable(productName)
                  : l10n.checkoutNotEnoughStock(available, productName),
            FirebaseException(code: 'unavailable' || 'deadline-exceeded') =>
              l10n.authErrorNetwork,
            _ => error.toString(),
          };
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(message), backgroundColor: AppColors.error),
          );
        },
      );
    });

    final config = ref.watch(deliveryConfigProvider).valueOrNull;
    final address = _currentAddress();
    final deliveryCharge = resolveDeliveryCharge(
      address: address,
      config: config,
    );
    final coupon = ref.watch(couponControllerProvider).coupon;
    final discount = coupon?.discountFor(cart.subtotal) ?? Money.zero;
    final grandTotal = cart.subtotal - discount + deliveryCharge;
    final l10n = AppLocalizations.of(context)!;

    // Same distance the charge was computed from — null whenever the charge
    // itself fell back to the flat placeholder (no coordinates yet).
    final distanceKm = (address.hasCoordinates && config != null)
        ? calculateDistanceKm(
            config.warehouseLat,
            config.warehouseLng,
            address.latitude!,
            address.longitude!,
          )
        : null;
    final eta = estimateDeliveryEta(
      distanceKm: distanceKm,
      now: DateTime.now(),
    );
    final etaLabel = switch (eta) {
      DeliveryEta.today => l10n.checkoutEtaToday,
      DeliveryEta.tomorrow => l10n.checkoutEtaTomorrow,
      DeliveryEta.fewDays => l10n.checkoutEtaFewDays,
      DeliveryEta.unknown => l10n.checkoutEtaUnknown,
    };

    return Scaffold(
      appBar: AppBar(title: Text(l10n.checkoutTitle)),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.checkoutDeliveryAddress,
                style: GoogleFonts.inter(fontWeight: FontWeight.w600),
              ),
              if (authState is AuthenticatedCustomer &&
                  authState.user.savedAddresses.isNotEmpty) ...[
                const SizedBox(height: 8),
                _SavedAddressChips(
                  addresses: authState.user.savedAddresses,
                  onSelected: (a) => setState(() => _applyAddress(a)),
                ),
              ],
              const SizedBox(height: 8),
              AddressFormFields(
                streetController: _streetController,
                cityController: _cityController,
                pincodeController: _pincodeController,
                resolvedAddress: _resolvedAddress,
                isLocating: _isLocating,
                onUseCurrentLocation: _useCurrentLocation,
              ),
              const SizedBox(height: 8),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: _saveAddress,
                title: Text(
                  l10n.checkoutSaveAddressToggle,
                  style: GoogleFonts.inter(fontSize: 13),
                ),
                onChanged: (v) => setState(() => _saveAddress = v ?? false),
              ),
              if (_saveAddress)
                TextFormField(
                  controller: _addressLabelController,
                  decoration: InputDecoration(
                    hintText: l10n.checkoutSaveAddressLabelHint,
                  ),
                  validator: (v) =>
                      _saveAddress && (v == null || v.trim().isEmpty)
                      ? l10n.checkoutSaveAddressLabelRequired
                      : null,
                ),
              const SizedBox(height: 24),
              Text(
                l10n.checkoutPaymentMethod,
                style: GoogleFonts.inter(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              _PaymentMethodCard(
                value: PaymentMethod.cod,
                groupValue: _paymentMethod,
                icon: Icons.payments_outlined,
                label: l10n.checkoutCod,
                onTap: () => setState(() => _paymentMethod = PaymentMethod.cod),
              ),
              const SizedBox(height: 8),
              _PaymentMethodCard(
                value: PaymentMethod.upi,
                groupValue: _paymentMethod,
                icon: Icons.qr_code_rounded,
                label: l10n.checkoutUpi,
                onTap: () => setState(() => _paymentMethod = PaymentMethod.upi),
              ),
              const SizedBox(height: 24),
              Text(
                l10n.checkoutOrderSummary,
                style: GoogleFonts.inter(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              SummaryRow(
                label: l10n.checkoutSubtotalItems(cart.items.length),
                value: cart.subtotal.formatted,
              ),
              if (discount.amount > 0)
                SummaryRow(
                  label: l10n.cartDiscount,
                  value: '-${discount.formatted}',
                  valueColor: AppColors.success,
                ),
              SummaryRow(
                label: (_latitude != null && _longitude != null)
                    ? l10n.checkoutDeliveryCharge
                    : l10n.checkoutDeliveryChargeEstimated,
                value: deliveryCharge.formatted,
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(
                    Icons.local_shipping_outlined,
                    size: 14,
                    color: context.textSecondary,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    etaLabel,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: context.textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Divider(),
              AnimatedMoneyRow(
                label: l10n.checkoutGrandTotal,
                amount: grandTotal.amount,
                bold: true,
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                label: l10n.checkoutPlaceOrder,
                icon: Icons.check_circle_outline_rounded,
                isLoading: _placing || checkoutState.isLoading,
                onPressed: _placeOrder,
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

/// A selectable payment-method row styled as a bordered card that highlights
/// violet when chosen, matching the Figma reference's selected-state
/// treatment (used everywhere else in the app a choice needs to stand out).
class _PaymentMethodCard extends StatelessWidget {
  final PaymentMethod value;
  final PaymentMethod groupValue;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _PaymentMethodCard({
    required this.value,
    required this.groupValue,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final selected = value == groupValue;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return MergeSemantics(
      child: PressScale(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary.withOpacity(0.06) : null,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected
                ? AppColors.primary
                : (isDark ? AppColors.borderDark : AppColors.borderLight),
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.inter(fontWeight: FontWeight.w600),
              ),
            ),
            Radio<PaymentMethod>(
              value: value,
              groupValue: groupValue,
              onChanged: (_) => onTap(),
              activeColor: AppColors.primary,
            ),
          ],
        ),
      ),
      ),
    );
  }
}

/// Quick-pick chips for a retailer's saved addresses — tapping one loads it
/// into the form below (still editable, not locked), same "prefill, not
/// commit" behavior as the default-address prefill this screen already did.
class _SavedAddressChips extends StatelessWidget {
  final List<AddressEntity> addresses;
  final ValueChanged<AddressEntity> onSelected;

  const _SavedAddressChips({required this.addresses, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      children: [
        for (final address in addresses)
          ActionChip(
            avatar: const Icon(Icons.place_outlined, size: 16),
            label: Text(
              address.label?.isNotEmpty == true
                  ? address.label!
                  : address.street,
            ),
            onPressed: () => onSelected(address),
          ),
      ],
    );
  }
}
