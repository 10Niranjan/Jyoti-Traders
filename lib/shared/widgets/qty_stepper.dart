import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/constants/app_colors.dart';
import '../../core/theme/theme_colors.dart';

/// +/- quantity control used on Cart rows and Home's Buy Again/Today's Picks
/// rows.
///
/// Counts whole units by default; pass [step]/[label] to drive it in grams
/// for a weight-priced line. [filled] switches between Cart's neutral grey
/// fill (default) and Home's solid-violet fill, matching the Polished
/// reference's two different row-stepper looks.
class QtyStepper extends StatelessWidget {
  final int qty;
  final ValueChanged<int> onChanged;
  final int min;
  final int max;
  final bool filled;

  /// How much one tap moves [qty].
  final int step;

  /// Overrides the bare number, e.g. `2.5 kg`.
  final String? label;

  const QtyStepper({
    super.key,
    required this.qty,
    required this.onChanged,
    this.min = 0,
    this.max = 999,
    this.step = 1,
    this.label,
    this.filled = false,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = filled ? Colors.white : context.textPrimary;

    return Container(
      decoration: BoxDecoration(
        // `cardBorder` (the old fill) is near-white in both themes, so in
        // dark mode the white digits sat on a white pill.
        color: filled ? AppColors.primary : context.inset,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StepperButton(
            icon: Icons.remove_rounded,
            semanticLabel: 'Decrease quantity',
            color: textColor,
            onTap: qty > min ? () => onChanged(qty - step) : null,
          ),
          Container(
            constraints: const BoxConstraints(minWidth: 32),
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              label ?? '$qty',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: textColor,
              ),
            ),
          ),
          _StepperButton(
            icon: Icons.add_rounded,
            semanticLabel: 'Increase quantity',
            color: textColor,
            onTap: qty < max
                ? () => onChanged((qty + step).clamp(min, max))
                : null,
          ),
        ],
      ),
    );
  }
}

class _StepperButton extends StatelessWidget {
  final IconData icon;
  final String semanticLabel;
  final Color color;
  final VoidCallback? onTap;

  const _StepperButton({
    required this.icon,
    required this.semanticLabel,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      enabled: onTap != null,
      label: semanticLabel,
      child: InkWell(
        onTap: onTap == null
            ? null
            : () {
                HapticFeedback.selectionClick();
                onTap!();
              },
        child: ConstrainedBox(
          constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
          child: Center(
            child: Icon(
              icon,
              size: 18,
              color: onTap == null ? color.withOpacity(0.4) : color,
            ),
          ),
        ),
      ),
    );
  }
}
