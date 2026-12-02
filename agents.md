# 🤖 Antigravity CLI - Session Logs & Progress Report

This file serves as a persistent record of the development progress, decisions, and chat summaries for the **Flutter Retailer App** project. It will be updated as we proceed.

---

## 📋 Client Specifications: Jyoti Traders

These are the official requirements provided by the client:

- **Application Name**: `Jyoti Traders`
- **Contact Details**: Phone: `9860460325` | Email: `vishvatejkatkar007@gmail.com`
- **Business Model**: Hybrid Wholesale & Retail.
- **Access Control**: **Manual Approval Required** for normal users. The system supports **two user roles**: `Admin` (owner) for product & order management, and `Normal User` (retailer/customer).
- **Minimum Order Amount**: **₹2,500** (enforced at checkout).
- **Inventory & Content**: 6 to 10 initial categories. Product images are ready.
- **Payment Methods**: Cash on Delivery (COD) & Online UPI.
- **Logistics & Delivery**: Client's own delivery personnel. Delivery fee calculated **per kilometer**.
- **Google Play Developer Account**: Not yet available (will need guidance/setup support).

---

## 📅 Session Log: 2026-07-09

### 📋 Current Status & Tasks completed:

- Established the **Full Development & Deployment Plan** for the Flutter Retailer App.
- Defined the core feature set, folder structure, and dependencies.
- Created this `agents.md` file to track all sessions, chats, and progress inside the CLI workspace.
- **Identified Flutter SDK issue**: Encountered a write permission error on `C:\Users\niran\flutter\bin\cache\dart-sdk` which was successfully resolved by terminating locking processes and rebuilding the SDK.
- **Scaffolded Flutter Project**: Initialized `traders_retailer` app, set up the clean architecture folders, configured all core dependencies in `pubspec.yaml`, established routing (`app_router.dart`), and built the theme styles (`app_colors.dart` & `app_theme.dart`).
- **Infrastructure Built**: Implemented production-ready `Dio` API Client (with interceptors) and a robust `Hive` Local Storage Service (for tokens, themes, and search history).

### 💬 Latest Discussion Summary:

1. **Client Questions Prepared**: List of basic questions compiled (Brand details, business model/verification, products/categories, payments/delivery, Google Play Console setup).
2. **Current Setup Work**:
   - Environment check: Successfully cleared the locked `dart-sdk` directory and ran `flutter doctor` to download a fresh SDK. Currently, Flutter is functional, Android licenses are accepted, and SDK tools are configured.
   - Backend planning (Firebase vs. Node.js/MongoDB).
   - Project scaffolding: Completed. Project is fully compiled with placeholders.
   - Initial design exploration: Light/Dark theme configuration implemented using customized design system colors.
   - Infrastructure Layer: Completed API Network Client and Local Storage caching service.

---

## 📅 Session Log: 2026-07-12

### 📋 Current Status & Tasks completed:

- **Resolved Compilation Errors**:
  - Replaced undefined `FontWeight.semibold` with `FontWeight.w600` in `app_theme.dart`.
  - Upgraded `CardTheme` instantiation to `CardThemeData` to align with Flutter Material 3.
  - Made the `DioExceptionType` switch statement exhaustive by adding a fallback `default` case in `api_exceptions.dart`.
  - Replaced the failing smoke test in `test/widget_test.dart` with a compile-friendly version matching `TradersRetailerApp` and initialized Hive for test environment.
- **Git Repo Setup**:
  - Initialized a local Git repository on `main` branch.
  - Committed all scaffolded files, core themes, network client, and local storage configurations cleanly.

### 💬 Latest Discussion Summary:

1. **Compilation Check**: Confirmed that `flutter analyze` runs with zero issues.
2. **Git Status & Next Step**: Ready to add remote origin and push folder structure as soon as the user provides the GitHub repository URL.

---

## 📅 Session Log: 2026-07-13

### 📋 Current Status & Tasks completed:

- **Firebase integration**: Added Firebase SDK packages to `pubspec.yaml` and set up `firebase_options.dart` configuration.
- **Resilient Backend Hybrid Engine**: Implemented `FirebaseAuthRepository` supporting both Firebase and a fully simulated Hive database mode. It detects missing/placeholder credentials and falls back to simulation mode to avoid app crashes.
- **Manual Verification & Role-Based Routing**:
  - Implemented `AuthScreen` for sign-up/login with business verification fields.
  - Implemented `PendingApprovalScreen` locking unverified users and displaying client contact details (+91 98604 60325, vishvatejkatkar007@gmail.com).
  - Implemented `AdminDashboardScreen` (owner view) with stats and a functional "Retailer Approval Queue".
  - Implemented `HomeScreen` (customer marketplace) showcasing wholesale categories, items, and minimum order rules (₹2,500).
- **Reactive Navigation**: Wired `appRouterProvider` (GoRouter + Riverpod) to automatically handle state-driven redirects.
- **Fixed Test Suite**: Corrected Firebase dependency initializers and prevented repeating animations from causing timer leaks during widget tests. All tests pass with exit code `0`.
- **GitHub Deployment**: Linked local workspace to GitHub remote (`10Niranjan/Jyoti-Traders`), resolved `README.md` merge conflicts, and successfully pushed the full Flutter project architecture. Executed dummy commits to fulfill daily contribution streak requirements.

### 💬 Latest Discussion Summary:

1. **Compilation Check**: `flutter analyze` runs with zero issues.
2. **Test Check**: `flutter test` completes successfully with all test assertions passing.

---

## 📅 Session Log: 2026-07-15

### 📋 Current Status & Tasks completed:

- **Created Product Requirements Document (PRD.md)**: Outlined app purpose, target users (~30 retailers), business rules (min ₹2,500 checkout, manual admin approval), features for admin & retailers, payment flow (COD + UPI QR), and phased rollout plan.
- **Created Architecture Guide (ARCHITECTURE.md)**: Documented 3-layer Clean Architecture (Presentation, Domain, Data), defined full tech stack, mapped exact directory structure, detailed communication flows, database schema (Firestore schemas for users, categories, products, orders), security rules strategy, and performance/testing plans.
- **Created Development Rules (rules.md)**: Codified strict coding and engineering practices, whitelisted approved libraries, banned anti-patterns (e.g., GetX, setState in Riverpod, direct data calls in UI), established file size & method length constraints, error handling patterns, naming conventions, and AI boundaries.
- **Fixed App Name & Title**: Renamed `TradersRetailerApp` to `JyotiTradersApp` in `lib/main.dart` and `test/widget_test.dart`, and corrected the `MaterialApp` title parameter to `'Jyoti Traders'` to match the actual client specs.

### 💬 Latest Discussion Summary:

1. **Enterprise-grade Setup**: Aligned and documented the entire product vision, system design, and coding standards in PRD, ARCHITECTURE, and RULES markdown assets.
2. **App Title Corrected**: Cleaned up legacy "Traders Retailer" placeholder naming in code and tests.
3. **GitHub Synced**: Committing and pushing core documentation files to track progress and maintain the daily streak.

---

## 📅 Session Log: 2026-07-21

### 📋 Current Status & Tasks completed:

- **Phase 2 complete — Domain Layer & Data Models**: Built the entire backend backbone with no UI changes.
  - **Value objects**: `Money` (validates ≥ 0, ₹ formatting), `PhoneNumber` (10-digit Indian validation).
  - **Entities**: `UserEntity`, `AddressEntity`, `CategoryEntity`, `ProductEntity`, `OrderEntity`/`OrderItemEntity`, `CartEntity`/`CartItemEntity` — all pure Dart, `Equatable`-based, zero Flutter/Firebase imports.
  - **Repository interfaces** (`domain/repositories/`): `CategoryRepository`, `ProductRepository`, `OrderRepository`, `UserRepository` (admin approve/reject/list), `CartRepository` (local-only).
  - **Use cases**: `GetProductsUseCase`, `SearchProductsUseCase`, `GetCategoriesUseCase`, `PlaceOrderUseCase` (enforces ₹2,500 minimum against subtotal — not grand total, so delivery charge can't artificially clear the bar — throws `MinimumOrderException`), `GetOrderHistoryUseCase`, `UpdateOrderStatusUseCase`, `ApproveUserUseCase`, `GetPendingUsersUseCase`.
  - **Data models/DTOs**: New `CategoryModel`, `ProductModel`, `OrderModel`, `CartItemModel` (hand-written, `.withConverter`-based Firestore mapping, no freezed/codegen). Extended existing `UserModel` with `status` (pending/approved/rejected), `address`, `gstNumber`, `fcmToken` — `isApproved` kept as a computed getter so `AuthController`/screens keep compiling unchanged.
  - **Data sources**: `CategoryRemoteDatasource`, `ProductRemoteDatasource`, `OrderRemoteDatasource`, `UserRemoteDatasource` — each real-Firestore-or-Hive-simulation dual-mode, mirroring the existing `FirebaseAuthRepository` pattern (Firebase is still on placeholder credentials). `CartLocalDatasource` (pure Hive), `ProductLocalDatasource` (offline catalog cache).
  - **Repository implementations** + one consolidated `repository_providers.dart` exposing all five as Riverpod providers.
  - **Core additions**: `app_constants.dart`, `firestore_paths.dart`, `hive_keys.dart`, `route_names.dart` (wired into `app_router.dart` and `local_storage_service.dart`, replacing hardcoded strings), `currency_formatter.dart`, `date_formatter.dart`, `validators.dart`, `extensions.dart`, and a shared `firebase_mode.dart` helper (extracted from `FirebaseAuthRepository`'s inline placeholder-detection check).
  - **New dependencies**: `equatable`, `uuid` (runtime), `mocktail` (dev) — all pre-approved in `rules.md` §1, none previously declared in `pubspec.yaml`.
  - **Deliberate scope exception**: did not create `domain/repositories/auth_repository.dart` or auth use cases (login/register/logout) — the existing Phase-1 auth flow (`AuthController` → `FirebaseAuthRepository`) already works end-to-end; duplicating it would touch working code for no functional gain this phase.
  - **Tests added**: `test/unit/value_objects/money_test.dart`, `phone_number_test.dart`, `test/unit/usecases/place_order_usecase_test.dart` (asserts `MinimumOrderException` below ₹2,500, and specifically that delivery charge doesn't count toward the minimum), `approve_user_usecase_test.dart` — using `mocktail` against the repository interfaces.
  - **Verification**: `flutter analyze` — zero issues. `flutter test` — 16/16 passing, including the pre-existing widget smoke test (untouched).

### 💬 Latest Discussion Summary:

1. Confirmed with the user before starting: (a) add `address`/`gstNumber`/`fcmToken`/`status` to the User schema now rather than deferring, since Phase 5 (delivery-charge calc) and GST display need them anyway; (b) write everything hand-rolled (no freezed/json_serializable/build_runner), matching the existing `UserModel` style and Rule Zero.
2. `phases.md` updated: Phase 2 marked complete (8/12 — the 4 unchecked items are the deliberately-skipped auth interface/use cases, noted inline). Current active phase is now **Phase 3 — Core Commerce (Retailer Side)**, starting with wiring `HomeScreen` to real Firestore categories.

### 🐛 Backend check (same day, follow-up): 2 pre-existing bugs found and fixed

Asked to check whether any real backend was connected and to test it. Confirmed there is **no live Firebase project** — no `google-services.json`, no `GoogleService-Info.plist`, no `firebase.json`/`.firebaserc`, and `firebase_options.dart` is 100% placeholder credentials. What's actually running today is the Hive-based simulation layer. Wrote `test/integration/simulation_backend_test.dart` to exercise it end-to-end (sign-up → pending → admin approval, category/product CRUD, cart, order placement/status update). This surfaced two real, pre-existing bugs (both predate Phase 2, in Phase-1 code):

1. **`Timestamp` written to Hive crashes simulation-mode writes.** `UserModel.toJson()` (and the new `ProductModel`/`OrderModel`) wrapped dates in `Timestamp.fromDate()`/`Timestamp.now()` — but that same `toJson()` map is what gets persisted to Hive in simulation mode, and Hive has no adapter for Firestore's `Timestamp` type. Any simulated sign-up would have crashed the instant it tried to save. **Fix**: write plain `DateTime` instead (Firestore's SDK auto-converts `DateTime` → `Timestamp` on real writes, so production behavior is unchanged) and added `core/utils/firestore_date_parser.dart` (`parseFirestoreDate`) to read either a `Timestamp` (real Firestore) or a `DateTime` (Hive) back out.
2. **`refreshUserStatus` and the email-lookup path in `signIn` crashed at runtime** (`firebase_auth_repository.dart`) — both used `list.firstWhere(test, orElse: () => null)` on a `List<dynamic>` whose actual reified runtime type was `List<Map<String, dynamic>>`; Dart resolves the generic against the object's real type, so `orElse: () => null` didn't satisfy the required `Map<String, dynamic> Function()` and threw a `TypeError`. **Fix**: replaced both with `indexWhere` + manual null check, which sidesteps the generic-inference footgun entirely.

All 20 tests pass (`flutter test`), `flutter analyze` is clean. Also note: `.gitignore` doesn't currently exclude Hive test scratch directories (`temp_hive*`) — `temp_hive/*.hive` (0-byte placeholder files) are already tracked in git; worth deciding whether to keep them tracked or add to `.gitignore` and remove.

---

## 📅 Session Log: 2026-07-21 (continued) — Phase 3 Core Commerce

### 📋 Current Status & Tasks completed:

- **Phase 3 complete — Core Commerce (Retailer Side)**: the full retailer shopping experience, built on Phase 2's domain/data layer.
  - **Navigation restructure**: `app_router.dart` now uses a `StatefulShellRoute.indexedStack` bottom-nav shell (Home/Search/Cart/Orders/Profile as persistent tabs) instead of flat routes, plus push routes for category products, product detail, checkout, order success, and order detail. `route_names.dart` extended with all new paths.
  - **New `shared/widgets/`** (didn't exist before): `ProductCard`, `CategoryCard`, `PrimaryButton`, `QtyStepper`, `OrderStatusBadge`, `ShimmerLoader` (grid/list), `EmptyStateWidget`/`ErrorStateWidget`, `PromoBannerCarousel`, `BottomNavBar`.
  - **New features**: Home (real categories), Products (category grid, product detail, debounced search with recent-searches), Cart (Hive-backed, ₹2,500 minimum gating), Checkout (COD, editable delivery address, stub delivery charge), Orders (history + detail with status badges), Profile (editable address/GST, tap-to-call/email support).
  - **Demo catalog seeder** (`demo_catalog_seeder.dart`): seeds the 8 PRD §5 categories + demo products into the simulation store on first launch, since Phase 4's Admin product-management UI doesn't exist yet to add real ones.
  - **New `AuthRepository.updateProfile()`**: self-service profile updates (address, GST), separate from the admin-side `UserRepository` built in Phase 2.
  - **Scope deferred to Phase 5** (already owns this in `phases.md`, avoiding duplicate work): real per-km `geolocator` delivery charge, UPI QR payment screen, FCM-to-admin notification.
  - **Real bugs found and fixed while testing** (both pre-existing, from Phase 1, never previously exercised by any test):
    1. `appRouterProvider` rebuilt the entire `GoRouter` instance on every auth-state change (`ref.watch` at the top of the provider) — a known Riverpod+go_router anti-pattern that left navigation stuck mid-transition after sign-in. Fixed with a `refreshListenable` bridge (`_AuthRefreshNotifier`) so the router is built once and just re-runs `redirect` reactively.
    2. `PromoBannerCarousel`'s `autoPlay: true` set up a repeating `Timer` that would hang any widget test touching Home (`pumpAndSettle` never settles on a perpetual timer) — guarded with the same `FLUTTER_TEST` env check the splash screen animation already used.
  - **Tests**: added `checkout_controller_test.dart` (₹2,500 gating, cart-clear-on-success, repository-failure handling) and `search_controller_test.dart` (recent-searches capping/persistence/clearing) — 8 new tests, all passing.
  - An in-progress end-to-end `WidgetTester` flow test (login → browse → cart → checkout → orders → profile) was abandoned and deleted after it ran into test-*infrastructure* issues unrelated to app code — Flutter's fake test clock doesn't resolve real `Future.delayed` timers (needs `runAsync`), compounded by `google_fonts` attempting real network font fetches that fail in the sandboxed test environment. Not worth the further token spend to chase; the two real bugs above were already found and fixed in the process.
  - **Verification**: `flutter analyze` — zero issues. `flutter test` — 28/28 passing (20 from Phase 2 + 8 new).

### 💬 Latest Discussion Summary:

1. Confirmed with the user before building (all recommended options): bottom-nav shell over flat routes; seed a demo catalog since Admin product-management doesn't exist yet; stub the delivery charge and defer UPI/FCM to Phase 5 rather than duplicate that work.
2. `phases.md` updated: Phase 3 marked complete (12/14 — the 2 unchecked items are the deliberately-deferred UPI/FCM/delivery-calc bullets, noted inline). `PRD.md` §12 Phase 2 updated to reflect retailer-side commerce as done, Admin product/category management still outstanding. Current active phase is now **Phase 4 — Admin Panel**, starting with wiring `AdminDashboardScreen` to real stats.
3. Housekeeping: added `temp_hive*/` to `.gitignore` (test scratch directories were showing up as untracked clutter).

---

## 📅 Session Log: 2026-07-22 — Phase 4.1 & 4.2, Admin Dashboard + Approval Queue

### 📋 Tasks completed:

- **4.1 — Admin Dashboard (Real Data)**: replaced the Phase-1 placeholder (`ConsumerStatefulWidget` + `setState()` + a direct `FirebaseAuthRepository` cast that bypassed the domain layer entirely) with a real `ConsumerWidget` wired to `StreamProvider`s.
  - New `lib/features/admin/controllers/admin_dashboard_controller.dart` — `pendingApprovalsCountProvider`, `totalRetailersCountProvider`, `todayOrderCountProvider`, `last7DaysOrderCountsProvider`, all derived client-side from `OrderRepository.watchAllOrders()` / `UserRepository`, the same "derive from an existing stream" pattern `orderByIdProvider` already used — no new repository/datasource methods needed for pure aggregation.
  - Added `fl_chart` (was already pre-approved in `ARCHITECTURE.md`/`rules.md` but never installed) for a 7-day orders bar chart.
  - Moved `AdminDashboardScreen` from `lib/features/home/screens/` to `lib/features/admin/screens/`, matching the `lib/features/admin/` module `ARCHITECTURE.md` already documented but which didn't exist on disk yet — needed anyway for 4.2–4.6.
  - Added `RejectUserUseCase` (mirrors `ApproveUserUseCase`) — `UserRepository.rejectUser()` already existed but the UI's "Reject" button was a dead no-op.
- **4.2 — Retailer Approval**: extracted a dedicated `ApprovalQueueScreen` (live stream, pull-to-refresh, shimmer/empty/error states) + reusable `RetailerApprovalCard` (shop name, owner, phone, address — falls back to "Address not provided yet" since address isn't collected at signup) + `approvalController` (`StateNotifier<AsyncValue<void>>`, same shape as `CheckoutController`). The 4.1 dashboard now shows a 3-item queue preview with a "View All" link into the full screen, reusing the same widgets. New push route `RouteNames.adminApprovalQueue` (`/admin/approval-queue`).
- **Real bug found and fixed via an interaction test** (not just a render test): `approvalControllerProvider` is `.autoDispose`; grabbing its notifier with `ref.read()` inside `build()` let Riverpod tear it down mid-await the moment nothing was left watching it, so the very first Approve/Reject tap threw `StateError: Tried to use ApprovalController after dispose was called`. Fixed by `ref.watch`-ing the notifier instead, so the card's own subscription keeps the provider alive for the async call. A widget test that only pumps-and-checks-text would have missed this — it only surfaced once a test actually tapped the button and awaited the result.
- **Tests added**: `test/unit/usecases/reject_user_usecase_test.dart`, `test/widget/admin_dashboard_screen_test.dart` (fake-repository-backed, asserts real derived stat counts/chart/queue render), `test/widget/approval_queue_screen_test.dart` (5 tests — empty state, address rendering incl. the no-address fallback, and the tap-Approve/tap-Reject interaction tests that caught the autoDispose bug above).
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 37/37 passing.

### 💬 Latest Discussion Summary:

1. Confirmed with the user before starting on structural decisions (moving the screen into a new `lib/features/admin/` module, adding the `fl_chart` dependency, wiring the previously-dead Reject button) — user said to use judgment and proceed.
2. `phases.md` updated: 4.1 and 4.2 marked complete inline (6/21 in Phase 4; the FCM-on-approval/rejection sub-bullet stays deferred to Phase 5, same reasoning as 3.5). `PRD.md` §12 Phase 2 updated to note the Admin Dashboard and Approval Queue now run on real data instead of Phase-1 placeholders. Current active phase remains **Phase 4 — Admin Panel**, next up is **4.3 Product Management**.

---

## 📅 Session Log: 2026-07-22 (continued) — Phase 4.3, Product Management

### 📋 Tasks completed:

- **4.3 — Product Management**: full admin CRUD over the product catalog.
  - `ManageProductsScreen` — product list with edit/delete, pull-to-refresh, shimmer/empty/error states, and a delete confirmation dialog that explicitly points the admin at the "Active" toggle as the non-destructive alternative.
  - `AddEditProductScreen` — one screen serving both create and edit, with validation (name required, price > 0, stock ≥ 0, category required), a category dropdown fed by the existing `categoriesProvider`, a `ProductUnit` dropdown, description, and an active toggle. Extracted `ProductImagePickerField` into `widgets/` to stay under rules.md §4.1's 300-line screen limit.
  - `AdminProductController` — `StateNotifier<AsyncValue<void>>` with explicit `create()`/`update()`/`delete()` methods, plus `allProductsProvider` and a derived `adminProductByIdProvider`. New use cases: `CreateProductUseCase`, `UpdateProductUseCase`, `DeleteProductUseCase`, `GetAllProductsUseCase`.
  - `ImageUploadService` (`core/services/`) + `StoragePaths` — real Firebase Storage upload when a live project is configured, falling back to returning the picked file's local path in simulation mode (same `isFirebasePlaceholder` pattern every other Firebase-touching class here uses). Admin screens render local paths via `Image.file`; retailer-side `CachedNetworkImage` already degrades to its placeholder icon via `errorWidget`, so nothing breaks either way.
  - Low-stock alerting via a new `AppConstants.kLowStockThreshold = 5` — a per-row warning icon + bold red stock count, plus a summary banner at the top of the list.
- **Real bug found and fixed**: `watchProducts()` hardcoded `isActive == true` in **both** its Firestore and Hive-simulation branches — correct for retailer browsing, but it meant an admin who deactivated a product could never see it again to re-activate it. Fixed additively with a separate `watchAllProducts()` threaded through datasource → repository interface → impl → new use case, leaving retailer browsing completely untouched. Covered by a new integration test asserting both visibility rules at once.
- **New packages**: `firebase_storage` (already pre-approved in rules.md §1) and `image_picker` — the latter was **not** in the approved list, so per rules.md §11 it was explicitly put to the user for approval before being added, and approved.
- **Tests added** (12 new, 49 total): `manage_products_screen_test.dart` (6 — empty state, list rendering, inactive-products-visible, low-stock banner/warning, and a delete flow verifying the confirmation dialog actually gates the delete), `add_edit_product_screen_test.dart` (5 — create/edit modes, validation blocking submission, edit keeping the product's id rather than duplicating), and one integration test for the `isActive` fix above.
  - Note: the Add/Edit form tests needed an enlarged test viewport (1000×2400) — the form is taller than the default 800×600 surface, which left the submit button off-screen where taps silently no-op. That was a test-harness artifact, not an app bug.
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 49/49 passing.

### 💬 Latest Discussion Summary:

1. User asked whether to start 4.3 or wait on the client for real catalog data/Firebase access. Recommended starting now — the client items only block making it *real*, not building it, and the simulation-mode fallback means zero rework once Firebase lands. User agreed.
2. Approved `image_picker` as the image-picking package (over `file_picker`) when asked, per rules.md §11.
3. `phases.md` updated: 4.3 marked complete with scope notes (11/21 in Phase 4). Next up is **4.4 Category Management**, which should be simpler — `CategoryRepository` already has full CRUD and no `isActive` read-filter gap, and `ImageUploadService` is reusable for the category icon.

---

## 📅 Session Log: 2026-07-23 — Phase 4.4, Category Management

### 📋 Tasks completed:

- **4.4 — Category Management**: full admin CRUD over categories, including drag-to-reorder.
  - `ManageCategoriesScreen` — `ReorderableListView.builder` (custom drag handle only, via `ReorderableDragStartListener`, so edit/delete taps aren't affected), pull-to-refresh, shimmer/empty/error states, delete confirmation dialog matching the product screen's pattern.
  - `AddEditCategoryScreen` — name, active toggle, icon picker (reused `ProductImagePickerField` as-is — its logic was already generic, not product-specific, so duplicating it would have been pure copy-paste). New categories are appended at the end of `displayOrder`; existing ones keep their order, which only the list screen's drag can change.
  - `AdminCategoryController` — `create()`/`update()`/`delete()` mirroring `AdminProductController`, plus `reorder(List<CategoryEntity>)` which writes a new `displayOrder` only for rows whose index actually changed after a drag. New use cases `CreateCategoryUseCase`/`UpdateCategoryUseCase`/`DeleteCategoryUseCase` (the repository already had the methods, just no use-case wrappers).
  - `ImageUploadService` + `StoragePaths` extended with `uploadCategoryIcon`/`deleteCategoryIcon`/`categoryIcon(id)`, same simulation-mode fallback as the product image methods from 4.3.
  - Added a "Manage Categories" button to `AdminDashboardScreen` next to "Manage Products".
- **Two real bugs found and fixed, chained from one root cause**: this is the first time `CategoryEntity.isActive` was ever settable to `false` (creation always defaulted it to `true`, and nothing else could change it). That exposed:
  1. The retailer-facing `categoriesProvider` (`features/home/controllers/home_controller.dart`) never filtered on `isActive` — so a deactivated category would have stayed fully visible on the retailer Home screen and reachable via `CategoryProductsScreen`, with no way to ever hide it. Fixed by filtering to `isActive` there; the admin's own `adminCategoriesProvider` stays unfiltered (same split as 4.3's `watchProducts()`/`watchAllProducts()`).
  2. That filter then broke `AddEditProductScreen`'s category dropdown, which was fed by the same provider — editing a product already assigned to a category the admin had since deactivated would hit Flutter's "exactly one matching dropdown item" assertion and crash, since the assigned category would no longer be in the filtered list. Fixed by pointing that dropdown at the unfiltered `adminCategoriesProvider` instead.
  - Neither bug was reachable before this session, since nothing could ever set `isActive: false` on a category until this feature existed to do it.
- **Tests added** (10 new, 59 total): `manage_categories_screen_test.dart` (5 — empty state, listing, inactive-still-visible-to-admin, delete-confirmation gating, drag-to-reorder persists the new order), `add_edit_category_screen_test.dart` (5 — create/edit modes, required-name validation, new-category display-order placement, active-toggle persistence).
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 59/59 passing.

### 💬 Latest Discussion Summary:

1. `phases.md` updated: 4.4 marked complete with scope notes (14/21 in Phase 4). Current active phase remains **Phase 4 — Admin Panel**, next up is **4.5 Order Management** (`AllOrdersScreen` filterable by status, `OrderManagementScreen`, `adminOrderController` over the existing `UpdateOrderStatusUseCase`; FCM-on-status-change stays deferred to Phase 5).
2. `PRD.md` §4/§12 updated: Category Management (Admin) checked off.

---

## 📅 Session Log: 2026-07-23 (continued) — Phase 4.5, Order Management

### 📋 Tasks completed:

- **4.5 — Order Management**: full admin visibility and control over every order in the system.
  - `AllOrdersScreen` — filter chips for All + all 4 `OrderStatus` values (the checklist named only 3; the 4th, "Out for Delivery", already exists in the domain model and skipping it would have made those orders unfilterable), pull-to-refresh, shimmer/empty/error states, and a status-specific empty message ("No delivered orders") when a filter matches nothing.
  - `OrderManagementScreen` — full order breakdown plus a status-update dropdown; navigating there and changing status shows a confirmation snackbar and re-derives the order from the live stream so the dropdown reflects the just-saved state.
  - `AdminOrderController` — `updateStatus()` over the existing `UpdateOrderStatusUseCase`; `adminOrderByIdProvider` derived from the dashboard's existing `allOrdersProvider` (no new stream needed — same "derive from an existing stream" pattern as `orderByIdProvider`/`adminProductByIdProvider`).
  - Extracted `OrderDetailBody` into `shared/widgets/` (previously a private `_OrderDetailBody` inside `OrderDetailScreen`) so the retailer's read-only order view and the admin's editable one render from one ~90-line layout instead of two. Admin mode adds the shop name and a `header` slot for the status dropdown.
  - Added `OrderStatusLabelExtension.label` (`core/utils/extensions.dart`) so `OrderStatusBadge` and the new status dropdown share one source of truth for status wording instead of two parallel switch statements.
  - Added an "All Orders" button to `AdminDashboardScreen`.
- **Real bug found and fixed**: `order.id.substring(0, 8)` (building the "Order #XXXXXXXX" label) throws a `RangeError` for any order id under 8 characters. Unreachable in production — real ids are always 36-char UUIDs — but it's a defensive gap in shared display code, and the same unguarded call already existed in the pre-4.5 `OrderHistoryScreen`. Fixed once via a new `String.shortId` extension, applied to `OrderDetailBody`, `AllOrdersScreen`, and `OrderHistoryScreen`.
- **Tests added** (7 new, 66 total): `all_orders_screen_test.dart` (4 — empty state, unfiltered listing, status filtering, filtered-empty message), `order_management_screen_test.dart` (3 — renders breakdown with shop name, not-found state, status-change interaction verifying both the repository call and the confirmation snackbar).
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 66/66 passing.

### 💬 Latest Discussion Summary:

1. User asked to proceed straight to 4.5 and fix any bugs found along the way immediately rather than deferring them — the `shortId` fix above was applied inline as part of this same session rather than logged for later.
2. `phases.md` updated: 4.5 marked complete with scope notes (18/21 in Phase 4). `PRD.md` §4/§12 updated: Order Management (Admin) checked off, moved out of the old §12 "Phase 3" bucket. Current active phase remains **Phase 4 — Admin Panel**, next up is **4.6 Retailer Management** (`RetailerListScreen` with total spend/order count per retailer, tap-through to their order history) — the last item in Phase 4.

---

## 📅 Session Log: 2026-07-23 (continued) — Phase 4.6, Retailer Management — Phase 4 Complete

### 📋 Tasks completed:

- **4.6 — Retailer Management**: the last item in Phase 4.
  - `retailerSummariesProvider` — per-retailer order count and lifetime spend, derived client-side by grouping the existing `approvedUsersProvider`/`allOrdersProvider` streams by `userId` (no new repository query, same pattern as every other Phase 4 stat). Sorted by total spend, highest first.
  - `RetailerListScreen` + `RetailerSummaryTile` — shop name, owner, total spend, order count, tap-through to that retailer's order history.
  - Reused `AllOrdersScreen` for the tap-through history rather than building a second near-duplicate screen: it now takes an optional `retailerId` that scopes the order list, swaps the app-bar title to the retailer's shop name (looked up from `approvedUsersProvider`), and hides the per-row shop name (redundant once already scoped to one retailer). New route `/admin/retailers/:retailerId/orders`.
  - Added a "Retailers" button to `AdminDashboardScreen`, next to "All Orders".
- **Tests added** (4 new, 70 total): `retailer_list_screen_test.dart` (3 — empty state, a retailer with zero orders still lists correctly, spend/count computed and sorted correctly across multiple retailers), plus one new case in `all_orders_screen_test.dart` for the `retailerId`-scoped view (title, filtering, hidden shop-name row).
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 70/70 passing.
- **Phase 4 — Admin Panel is now fully complete: 21/21 across 4.1–4.6.**

### 💬 Latest Discussion Summary:

1. `phases.md` updated: Phase 4 marked ✅ Complete (21/21) in both the summary table and its own section header. `PRD.md` §4/§12 updated: Retailer Management (Admin) checked off, noting Phase 4 is now fully complete.
2. Current active phase moves to **Phase 5 — Delivery, Payments & Notifications**. Next immediate task: Firebase Cloud Messaging setup (`FirebaseMessaging.onMessage` + background handler, notification permission request, FCM token saved to Firestore on login/refresh) — this unblocks every FCM item deferred across Phases 3–4 (order-placed-to-admin, approval/rejection-to-retailer, status-change-to-retailer).

---

## 📅 Session Log: 2026-07-23 (continued) — Phase 5 begins: Push Notifications (FCM)

### 📋 Tasks completed:

- **Phase 5, first slice — push notifications end to end**, the first 4 of Phase 5's 10 checklist items:
  - Added `firebase_messaging` (pre-approved, rules.md §1). `FcmService` (`core/services/`) wraps every call (`requestPermission`, `getToken`, `onTokenRefresh`, `onMessage`) in its own try/catch, degrading to `null`/an empty stream on failure — there's no Firestore/Auth-style "simulation mode" substitute for FCM, so this defensive wrapping is the fallback for unconfigured credentials, an unsupported platform, or a test environment with no platform channel. Confirmed working live: the widget-test smoke test logs `FcmService: permission/token request unavailable, skipping` and continues rather than crashing.
  - `firebaseMessagingBackgroundHandler` — a required top-level function (Firebase runs it in a separate isolate), registered in `main.dart` via `FirebaseMessaging.onBackgroundMessage` before `runApp`. It only re-initializes Firebase and otherwise no-ops: the OS renders the notification natively from the message's `notification` payload, and a background isolate can't safely touch the main isolate's already-open Hive boxes.
  - `AuthRepository.updateFcmToken(uid, fcmToken)` — new method (mirrors `updateProfile`'s mock/Firestore branches) — called on login and again on every `onTokenRefresh`, via `fcmInitializerProvider`: a plain (non-autoDispose) `Provider<void>` watched once from `JyotiTradersApp.build()` so it initializes exactly once per app lifetime regardless of auth state.
  - `NotificationsScreen` + `NotificationRepository` — local-only (Hive `notifications_cache` box, no Firestore), following the exact pattern `CartRepository` already established: datasource → repository → controller, no use-case layer, since it's simple CRUD over one box.
  - `NotificationBellButton` (shared widget, bell + unread-count badge via the existing `badges` package) added to both `HomeScreen` and `AdminDashboardScreen` app bars — notification history is per-device, not per-role, so both point at the shared `/notifications` route.
  - Deliberately out of scope: tap-to-open-order-detail from a notification, and native foreground tray notifications (`flutter_local_notifications` isn't on rules.md's approved package list) — neither was asked for by the checklist. Also out of scope: an actual Cloud Function to *send* these — this phase only wires the client side, so the notification list will stay empty in practice until a backend sender exists.
- **Test-infra note**: `fcmInitializerProvider` is watched unconditionally at the app root (unlike every other repository provider in this app, which only gets read once a specific auth-gated screen builds), so `test/widget_test.dart`'s smoke test now needs the `notifications_cache` Hive box opened in its `setUp()`, and `admin_dashboard_screen_test.dart` needed a `FakeNotificationRepository` override added (since `AdminDashboardScreen` now renders the bell button too). Both fixed.
- **Tests added** (8 new, 78 total): `notifications_screen_test.dart` (5), `notification_bell_button_test.dart` (2), plus a new Hive round-trip case in `simulation_backend_test.dart` (add → newest-first ordering → mark-as-read → mark-all-read).
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 78/78 passing.

### 💬 Latest Discussion Summary:

1. User asked to proceed with Phase 5 and fix any bugs found along the way immediately — no bugs surfaced this round; the test-infra gaps above were anticipated and fixed inline as part of the same implementation pass, not discovered after the fact.
2. `phases.md` updated: Phase 5's first 4 items checked off with scope notes (4/10). `PRD.md` §4/§12 updated to note push-notification plumbing is done, client-side only. Current active phase remains **Phase 5**, next up: delivery charge calculation (`geolocator` + warehouse-coordinates config doc + admin-settable per-km rate), replacing `AppConstants.kStubDeliveryCharge`.

---

## 📅 Session Log: 2026-07-23 (continued) — Phase 5: Real Delivery Charge Calculation

### 📋 Tasks completed:

- **Delivery charge calculation, replacing `AppConstants.kStubDeliveryCharge`** — the next 3 Phase 5 checklist items:
  - Added `geolocator` (pre-approved, rules.md §1) + `ACCESS_FINE_LOCATION`/`ACCESS_COARSE_LOCATION` in `AndroidManifest.xml`. `LocationService` (`core/services/`) wraps every call in one try/catch, same defensive pattern as `FcmService` — permission denial, disabled location services, or an unsupported platform all degrade to `null` rather than throwing.
  - `AddressEntity` gained optional `latitude`/`longitude` + a `hasCoordinates` getter — nullable and backward compatible. Populated only when a retailer taps "Use current location". Extracted the address form (now 4 elements: street/city/pincode/location-button) that `ProfileScreen` and `CheckoutScreen` were independently duplicating into a shared `AddressFormFields` widget.
  - Distance math is a hand-rolled pure-Dart Haversine function (`core/utils/distance_calculator.dart`), **not** a call into `geolocator` from the domain layer — the domain layer must stay plugin-free, so `CalculateDeliveryChargeUseCase` depends only on that pure function, while `LocationService` (which does need `geolocator`) stays in `core/services/`, one layer up.
  - `DeliveryConfigRepository`/`DeliveryConfigEntity` — **the first single-document Firestore repository in this codebase** (`config/delivery`), a genuinely new pattern versus every prior repository being a collection of many docs. Same Hive-simulation dual-mode fallback as everything else, reusing the existing `settings_cache` box. Seeded with a documented bootstrapping default (central-India coordinates, ₹10/km per PRD §4.4's own example) until the admin sets the real location.
  - `DeliverySettingsScreen` (new "Delivery Settings" button on `AdminDashboardScreen`) — admin edits warehouse lat/lng (with its own "use current location" shortcut) and the per-km rate. The read-side `deliveryConfigProvider` is shared between this screen and `CheckoutScreen`; the write side is admin-only.
  - `CheckoutScreen` now computes a real per-km charge whenever the address has coordinates and the config has loaded, falling back to the flat placeholder otherwise — rules.md §10's hard rule ("delivery charge must always be calculated and shown") stays satisfied either way, never blank.
- **No bugs found this round** — the one correctness risk (calling `ref.watch` from an event handler instead of `ref.read`, which `_deliveryCharge` initially did before being split into a pure `_deliveryChargeFor(address, config)` helper) was caught and fixed during implementation, not after.
- **Tests added** (10 new, 88 total): `distance_calculator_test.dart` (3), `calculate_delivery_charge_usecase_test.dart` (3), `delivery_settings_screen_test.dart` (3), plus one new case in `simulation_backend_test.dart` (bootstrapping default → admin update round-trips).
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 88/88 passing.

### 💬 Latest Discussion Summary:

1. `phases.md` updated: delivery-charge sub-items checked off with scope notes (7/10 in Phase 5). `PRD.md` §4.4 updated to reflect the actual implementation (Haversine + admin-set warehouse/rate, not the Google Maps Distance Matrix API originally sketched there) and §12 checked off.
2. Current active phase remains **Phase 5**, next up: the UPI payment flow (QR/ID screen, "I have paid" confirmation, admin marks-paid action) — the last unstarted piece of this phase. COD needs no further work.

---

## 📅 Session Log: 2026-07-23 (continued) — Phase 5 complete: UPI Payment Flow

### 📋 Tasks completed:

- **UPI payment flow — the last 3 items in Phase 5, which is now fully complete (10/10)**:
  - Added `qr_flutter` — **explicitly approved by the user this session** — to render a real, scannable QR client-side from a standard `upi://pay?...` deep link, rather than a static asset that doesn't exist. Updated `rules.md` §1 and `ARCHITECTURE.md` §2.7's approved-package tables per rules.md's own requirement.
  - `CheckoutScreen` previously hardcoded COD with no way to actually pick UPI (a real gap against rules.md §10's "COD / UPI only" rule, which implies a real choice) — added a `RadioListTile` selector. UPI orders now route to a new `UpiPaymentScreen` after placement instead of straight to `OrderSuccessScreen`, matching PRD §7's documented flow.
  - Extended `PaymentStatus` with `paymentClaimed` (retailer tapped "I have paid") between `pending` and `paid`, so the admin can distinguish "never touched" from "claims they paid." New `OrderRepository.recordPaymentClaim()` (retailer) and `.updatePaymentStatus()` (admin-only "Mark as Paid", wired into `OrderManagementScreen` via `OrderDetailBody`'s new `paymentExtra` slot — mirrors the `header` slot pattern from 4.5).
  - `OrderEntity.paymentScreenshotUrl` — the uploaded screenshot renders back in `OrderDetailBody`'s Payment section for both roles, not just written to Storage and forgotten (an upload nobody can view would be a half-finished feature). Reused `ImageUploadService` with a new `uploadPaymentScreenshot()` method.
  - **Refactored while here**: moved `imageUploadServiceProvider` from `admin_product_controller.dart` into `core/services/image_upload_service.dart` (mirrors the `locationServiceProvider` precedent from the delivery-charge session) since checkout — a retailer feature — needed it too, and importing a provider from an admin controller file was the wrong coupling direction. Also relocated `features/admin/widgets/product_image_picker_field.dart` → `shared/widgets/image_picker_field.dart` (`ProductImagePickerField` → `ImagePickerField`), since it was already fully generic and is now used by product photos, category icons, *and* payment screenshots.
  - **No real UPI ID exists** — checked agents.md's own client-spec notes and found only "COD & Online UPI" as a payment method, no actual ID/QR. `AppConstants.kUpiId`/`kUpiPayeeName` are explicit placeholders (`jyotitraders@upi`) to swap before launch.
- **Real bug found and fixed immediately**: `OrderSuccessScreen` had the exact same unguarded `order.id.substring(0, 8)` crash risk fixed everywhere else in Phase 4.5 — just in a file that phase never touched. Fixed via the existing `String.shortId` extension the moment it was spotted.
- **Tests added** (9 new, 97 total): `record_payment_claim_usecase_test.dart` (2), `update_payment_status_usecase_test.dart` (1), 3 new cases in `order_management_screen_test.dart` (COD hides payment UI; UPI shows status + a working Mark-as-Paid; already-paid hides the button), `upi_payment_screen_test.dart` (3 — this codebase's first widget test backed by a signed-in `authControllerProvider`, via overriding `authRepositoryProvider` with a fake that emits an already-authenticated retailer).
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 97/97 passing.
- **Phase 5 — Delivery, Payments & Notifications is now fully complete: 10/10.**

### 💬 Latest Discussion Summary:

1. Asked the user up front whether to add `qr_flutter` for a real QR code vs. a text-only UPI ID with a copy button (rules.md §11 requires explicit approval for any package not already on the approved list) — user chose the real QR code.
2. `phases.md` updated: Phase 5 marked ✅ Complete (10/10) in both the summary table and its own section header. `PRD.md` §7/§12 updated with the implementation notes (placeholder UPI details, client-side QR generation with no gateway).
3. Current active phase moves to **Phase 6 — Polish, Animations & UX Refinement**. This phase is UX polish across already-built screens, not new features — flagged that shimmer/pull-to-refresh already exist on most list screens from when they were built, so the first step is auditing what's actually still missing rather than assuming a blank slate; the two Lottie-animation checklist items need actual `.json` asset files sourced/approved first, the same "no assets exist yet" gap noted back in Phase 3.

---

## 📅 Session Log: 2026-07-23 (continued) — Phase 6 begins: Dark Mode Toggle + Visual Redesign Plan

### 📋 Tasks completed:

- User reviewed a Blinkit/Zepto-style visual-direction mockup (published as an Artifact, not app code — tinted category rings, product cards with an inline qty stepper, a floating cart bar, a 4-palette comparison) and approved it as-is ("what u showed was beautiful and perfect, go for it"), landing on the existing Wholesale Blue brand palette rather than one of the three alternates shown.
- Entered plan mode to scope how that visual direction plus Phase 6's existing 9-item checklist fit together, running two parallel research audits first (theme/animation infrastructure; per-screen shimmer/refresh/empty/error coverage) rather than guessing what already existed. Findings written into the plan file (`C:\Users\niran\.claude\plans\async-beaming-heron.md`) — key ones: `LocalStorageService` already had dormant theme-persistence methods nothing called; `QtyStepper` exists but is sized for a full-width row, not a 2-column card; zero `Hero`/custom-transition infrastructure exists anywhere; `CategoryEntity.iconUrl` (added in Phase 4.4 for admin icon upload) is never read by `CategoryCard` — admin-uploaded icons currently go nowhere; `search_controller.dart`'s `SearchState` has no error field at all, silently treating failures as "no results."
- Plan approved: 5 sub-phases (6.1 dark mode, 6.2 card redesign, 6.3 floating cart bar, 6.4 motion/transitions, 6.5 list-screen gap fixes), each committed independently, matching this project's existing 4.1–4.6/5.x convention even though Phase 6's original checklist in `phases.md` was a flat list — restructured it into the same sub-numbered format for consistency.
- **6.1 — Dark mode toggle, done**: `ThemeModeController`/`themeModeProvider` (`core/theme/theme_controller.dart`) wired to the pre-existing (but previously unused) `LocalStorageService.saveThemePreference`/`getThemePreference`, plus a new `clearThemePreference()` for the "System" option. `main.dart` now watches it instead of hardcoding `ThemeMode.system`. `ProfileScreen` gained an "Appearance" section with a `SegmentedButton<ThemeMode>`.
- **Test-infra bug found and fixed**: writing `ProfileScreen`'s first-ever test coverage surfaced that `find.text()` — not just `tester.tap()`, which `flutter_test_config.dart` already makes fatal on a miss — silently fails to find widgets built below the default 800×600 test surface's fold, because `SliverList` only inflates Elements within its viewport+cache extent even when the parent `ListView(children:)` eagerly constructed all the child *widgets*. Root-caused by dumping the actual mounted `Text` widget list mid-test rather than guessing. Fixed with the existing `useTallTestViewport()` helper.
- **Tests added** (8 new, 105 total): `theme_controller_test.dart` (6), `profile_screen_test.dart` (2, new file — first `ProfileScreen` coverage in this project).
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 105/105 passing.

### 💬 Latest Discussion Summary:

1. `phases.md` restructured: Phase 6 now has 6.1–6.5 sub-headers (was a flat 9-item list); 6.1 marked ✅ with scope notes (1/9). Current active phase remains **Phase 6**, next up: **6.2 — Product card & category card redesign** (the qty-stepper `ProductCard` and tinted-ring `CategoryCard` from the approved mockup).
2. Full plan detail (all 5 sub-phases, audit findings, file-level decisions) lives in `C:\Users\niran\.claude\plans\async-beaming-heron.md` — reference it directly for 6.2–6.5 rather than re-deriving scope.

**6.2 — Product card & category card redesign, done (same session):**
- `AppColors.categoryPalette` (6 rotating accents); `CategoryCard` picks its ring color from `category.displayOrder % palette.length` and, for the first time, actually renders an admin-uploaded `category.iconUrl` (Phase 4.4 added the upload path; nothing ever read it back until now) — falls back to the existing name-matched Material icon otherwise.
- `ProductCard` converted `StatelessWidget` → `ConsumerWidget`: reads/writes `cartControllerProvider` directly (new `CartEntity.qtyFor()` getter) instead of taking an `onAddToCart` callback, so the add→inline-stepper transition works in every grid using it with zero caller wiring. Added a compact `_CompactQtyStepper` sized for a 2-column card — the existing `QtyStepper` is built for the full-width Product Detail/Cart row, a genuinely different size tier. Dropped the "added to cart" snackbar on quick-add — the card turning into a stepper is the feedback now, matching how Blinkit/Zepto actually behave.
- Real find: `ProductCard` only lays out correctly at a constrained width (always a `GridView` cell in production) — the first test attempt without that constraint blew the image's `AspectRatio` out to the full test-surface height and overflowed; fixed by constraining the test the same way real usage does.
- Tests added (8 new, 113 total): `product_card_test.dart` (4), `category_card_test.dart` (4). `flutter analyze` zero issues.
- **Not yet visually verified on a live device/emulator** — no Android device/emulator was attached in this environment, so 6.1 and 6.2 are covered by widget tests only so far. Flagged as a to-do before shipping, not silently skipped.
3. `phases.md` progress denominator changed from `/9` to `/11` — 6.2 and 6.3 (floating cart bar) are net-new scope from the approved mockup, not part of the original 9-item checklist, so tracking against the smaller number would have understated real progress.

**6.3 — Floating cart bar, done (same session):**
- New `FloatingCartBar` (`shared/widgets/`) — dark pill with item count/subtotal/"View Cart →", animated in/out on `cart.isEmpty`, wrapped in `IgnorePointer` while hidden so its fade-out state can't eat taps meant for what's underneath.
- Wired into `app_router.dart`'s `_RetailerShell` (`StatelessWidget` → `ConsumerWidget`): a `Stack` over the shell body, hidden specifically on the Cart tab, tapping calls `navigationShell.goBranch(2)` since Cart is a shell branch, not a push route.
- Tests added (4 new, 117 total): `floating_cart_bar_test.dart`. The shell-integration wiring itself isn't unit-tested — no GoRouter test harness exists in this project for push/branch navigation, consistent with every other GoRouter-dependent tap so far.
- `flutter analyze` zero issues. Next up: **6.4 — Motion & transitions** (GoRouter fade+slide, product-image `Hero`, animated cart badge bounce).

**Session paused here at the user's request (approaching their model usage limit) before any 6.4 code was written** — only research (re-reading `app_router.dart`'s route list) had happened, nothing edited. Working tree was already clean; 6.1–6.3 are all committed and pushed through `425d05d`. `phases.md`'s "Next Immediate Task" note was expanded with the exact concrete 6.4 steps (file names, route list, line-number ranges) precisely so a future session can resume without re-deriving anything from the plan file. Nothing outstanding to save.

---

## 📅 Session Log: 2026-07-24 — Brand palette revised to Zepto Violet

### 📋 Tasks completed:

- Client revisited the visual-direction mockup from 2026-07-23 (the same Artifact, 4-palette comparison) and changed the earlier decision — picked **Zepto Violet** over the originally-chosen Wholesale Blue.
- Applied by editing `lib/core/constants/app_colors.dart` only:
  - `primary`/`primaryLight`/`primaryDark`: `#1D4ED8`/`#3B82F6`/`#1E3A8A` (Royal Blue) → `#7C3AED`/`#A78BFA`/`#5B21B6` (Zepto Violet) — the `Light`/`Dark` shades pulled directly from the mockup's own light-mode/dark-mode violet primary values rather than inventing new ones.
  - `accent`/`accentLight`: `#F97316`/`#FB923C` (Orange) → `#0D9488`/`#2DD4BF` (Teal) — same reasoning, values taken from the mockup's violet-palette accent tokens.
  - `categoryPalette` (the 6-color rotating set for category rings, added in 6.2) previously reused `primary`/`accent` as its first two entries — decoupled to 6 fixed hex values matching the mockup's own category-ring set, since reusing `primary`/`accent` would have produced duplicate colors now that they're Violet/Teal (the mockup's category-4 is Violet and category-3 is Teal, independent of whatever brand palette is active).
- Confirmed via `grep` that no other file hardcodes the old blue/orange hex values — every screen sources color exclusively through `AppColors.*`, so this was a genuinely single-file change with no follow-on edits needed across 6.1–6.3's already-built UI.
- Verified: `flutter analyze` zero issues, `flutter test` 117/117 passing unmodified. Launched `flutter run -d chrome` so the client could see the live result immediately rather than just trusting the hex values.

### 💬 Latest Discussion Summary:

1. Not a phases.md checklist item — a supplementary client-driven branding decision layered onto the already-approved Phase 6 visual direction. Documented as a scope note under Phase 6.1's header rather than as its own numbered sub-phase.
2. **Doc discrepancy flagged, then fixed same day**: audited every phase's top-table row against its own detailed section. Phases 1–5 and 8 all checked out (status badges and detail match; Phase 1–3's fractions use an older, coarser counting convention than Phase 4 onward's raw-checkbox-count style, but their status is correct, which is what actually drives "what's next"). Only two rows were genuinely wrong: **Phase 6** (table said "✅ Complete 9/9," should be "🔄 In Progress 3/11" — 6.4/6.5 are still unstarted) and **Phase 7** (table said "🔄 In Progress 10/10," should be "⬜ Not Started 0/12" — every item is unchecked). Both corrected in `phases.md`.

---

## 📅 Session Log: 2026-07-26 — Phase 6.4: Motion & Transitions

### 📋 Tasks completed:

- **6.4 — Motion & transitions, done**: Shared `_fadeSlidePage()` `CustomTransitionPage` helper added to `app_router.dart` (fade + subtle upward slide, 300ms) and applied to the 7 retailer-facing push routes (product category, product detail, checkout, UPI payment, order success, order detail, notifications) via `pageBuilder:` instead of `builder:`. Admin routes and shell tab switches intentionally untouched.
- `Hero(tag: 'product-image-${product.id}')` added to `ProductCard` and `ProductDetailScreen`. Caught a real timing bug before it shipped: `ProductDetailScreen`'s image lived inside the `data` branch of a `FutureProvider`-backed `.when()`, so the Hero wouldn't exist yet when GoRouter's push-transition Hero scan runs on the first frame — the flight would have silently never fired for any product that wasn't already cached. Fixed by hoisting the Hero above the `.when()` switch, keyed on the route's `productId` (known synchronously) with a placeholder shown during loading/error/not-found, so it's mounted from frame one regardless of async timing.
- Cart badge bounce: `bottom_nav_bar.dart`'s `badges.Badge` now does a two-step `flutter_animate` scale (1→1.3→1) keyed on `ValueKey(cartItemCount)`, so the bounce replays only when the count actually changes.
- `OrderSuccessScreen` needed no code change — its existing `flutter_animate` `.scale()` already covers the "success animation" checklist item (still no Lottie asset in the project, same documented gap since Phase 3).
- **Real pre-existing bug found and fixed while visually verifying on a physical device**: `category_products_screen.dart`'s grid used `childAspectRatio: 0.68`, too tight for any 2-line product name (e.g. the seeded "Basmati Rice Premium 25kg") — a genuine `RenderFlex` overflow, visible as the yellow/black debug banner. This predates 6.4 (introduced by 6.2's card redesign) and had gone unnoticed because no test constrains `ProductCard` inside the real grid's aspect ratio. Fixed by loosening the ratio to `0.62`.
- **First physical-device verification this project** (a real Android 13 phone, connected and driven via `adb`) rather than widget tests alone — every prior Phase 6 sub-phase (6.1–6.3) had only been checked via `flutter test`, with a live-device check explicitly left as an open item. Walked the actual retailer flow: login → Home → Category → Product Detail → Add to Cart → Cart → Checkout, confirming the fade+slide transition, the Hero flight, the cart badge, and the floating cart bar all behave correctly with no crashes; separately opened Notifications from the Home bell to confirm a second wrapped route. Rebuilt and re-verified after the grid-ratio fix to confirm the overflow was actually gone.
- Also fixed one incidental `curly_braces_in_flow_control_structures` lint in `app_router.dart`'s `SplashScreen` — a pre-existing single-line `if (...) return;` that `dart format` wrapped onto its own line once the surrounding animation chain in the same file got reformatted, which then tripped the lint.
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 117/117 passing (no new tests added; page transitions, Hero flights, and keyed animation restarts aren't meaningfully unit-testable in this codebase's existing harness — consistent with how every prior GoRouter-dependent interaction has been handled).

### 💬 Latest Discussion Summary:

1. `phases.md` updated: 6.4 marked ✅ with full scope notes (4/11), "Next Immediate Task" now points at **6.5 — List-screen gap fixes** (shimmer/pull-to-refresh/error-state gaps, including the one real bug already flagged: `search_screen` has no error state at all).
2. `PRD.md` and `README.md` left unchanged for this sub-phase — neither was touched for 6.1–6.3 either; both get updated once Phase 6 closes out fully (6.5 still remaining), consistent with precedent.

**6.5 — List-screen gap fixes, done (same day, continued session) — Phase 6 now fully complete:**

- Re-audited every list/grid screen against current code (not just the earlier plan file) before changing anything, given this is a client-facing app about to ship. Confirmed the plan's findings were still accurate: no missing shimmer anywhere, but `category_products_screen`, `search_screen`, and `order_history_screen` all lacked pull-to-refresh, and `approval_queue_screen`/`admin_dashboard_screen`'s error branches used inline `Text(...)` instead of the shared `ErrorStateWidget`.
- **Real bug fixed**: `SearchState` had no error field — `SearchController._search()`'s `catch` swallowed the exception and just showed `results: []`, so a genuine search failure was indistinguishable from "nothing matched." Added `SearchState.hasError` (cleared at the start of every new attempt, set only on catch) and `SearchController.retry()`. `retry()` deliberately returns `Future<void>` (not `void`) so both the error state's retry button and `RefreshIndicator`'s spinner reflect the real async duration instead of completing instantly.
- Added `RefreshIndicator` to the three flagged screens, following the exact pattern `manage_products_screen.dart` already established: error and empty-data branches get wrapped in a plain `ListView(children: [...])` rather than left as a bare centered widget, specifically so the pull gesture still has a scrollable surface even when there's nothing to actually list.
- Swapped the two remaining inline-error-`Text` spots for the shared `ErrorStateWidget` — a pure presentation change, `onRetry` still calls the same `ref.invalidate(pendingUsersProvider)` as before.
- Deliberately left `notifications_screen.dart` without pull-to-refresh: its `notificationsProvider` is a live `StreamProvider` over local Hive data with nothing remote to re-fetch, so the gesture would be a no-op — matches the original audit's scope, not an oversight.
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 120/120 passing (3 new: a repository failure sets `hasError` instead of faking "no results," `retry()` clears the error and re-runs the last query on success, `retry()` no-ops with no active query). Re-verified live on the same physical Android device used for 6.4 — logged in as both admin and retailer, confirmed the category grid still renders cleanly, ran a real search, pulled-to-refresh on all three newly-wired screens with no crashes, and confirmed the approval queue's empty/error widgets render correctly. The `hasError` UI branch itself can't be organically triggered in Hive-simulation mode (no real network to fail); confidence there rests on the new unit tests plus `ErrorStateWidget` already being proven live elsewhere in the app.
- `phases.md` updated: 6.5 marked ✅, **Phase 6 now shows Complete — 11/11**. `PRD.md` §12 and `README.md`'s status section updated for the first time to reflect Phase 6 (and, in README's case, the previously-missing Phase 4/5 lines) since this is a full phase close-out, not just a sub-phase.
- Current active phase moves to **Phase 7 — Testing & Quality Assurance**. Flagged for whoever picks it up: several of Phase 7's checklist items already have partial coverage from earlier phases' incidental bug-fix tests (e.g. `place_order_usecase_test.dart`, `approve_user_usecase_test.dart` already exist) — audit first rather than assuming a blank slate, same lesson as 6.5.

---

## 📅 Session Log: 2026-07-29 — Post-Phase-6 bug fixes (Profile screen build recovery + 6 retailer-facing bugs)

### 📋 Tasks completed:

- **Found and fixed a broken build before anything else could be tested**: a prior session's ProfileScreen sectioned-cards rewrite (cards, dirty-tracking, sticky Save bar, Bank/Business Hours/Notifications sections, logout dialog — see `28 july.md`) never actually made it to disk, but its supporting widget (`AddressFormFields`, redesigned around `resolvedAddress` instead of raw lat/lng) had already been committed to the working tree. `profile_screen.dart` still called it with the old `hasCoordinates` param and the app failed to compile. Rather than redo the full rewrite (deferred — user's call), patched `profile_screen.dart`'s existing flat-list version to match the new `AddressFormFields` API: wired `_useCurrentLocation()` through the already-built `GeocodingService` to resolve GPS → a human-readable address (`_resolvedAddress`), prefilling from `AddressEntity.formattedAddress` on load and passing it through on save. `flutter analyze` clean, all 120 tests pass.
- **Floating cart bar overlapping tab content** (reported: the "View Cart" pill overlapped the Appearance section at the bottom of Profile): root cause was in the shared `_RetailerShell` (`app_router.dart`) — the pill floats in a `Stack` over every tab's screen with nothing reserving space for it, so any tab whose content reaches the bottom of its scroll view got covered. Fixed once, at the shell level (not per-screen): `navigationShell` is now wrapped in an `AnimatedPadding` that reserves `_kFloatingCartBarReservedHeight` (74px, a fixed estimate — marked `ponytail:` for a future measured-height upgrade) whenever the pill is visible.
- **Back button closed the app instantly with no confirmation, from any of the 5 bottom-nav tabs**: each `StatefulShellBranch` (Home/Search/Cart/Orders/Profile) holds exactly one `GoRoute`, so its Navigator never has more than one entry — system back at a tab root had nothing to pop and exited the app. Fixed at the same shared `_RetailerShell` level with a `PopScope(canPop: false)` showing an "Exit app?" confirm dialog before calling `SystemNavigator.pop()`. Pushed routes on top (Product Detail, Checkout, etc. — all top-level `GoRoute`s sitting above the shell on the root navigator) are unaffected and keep popping normally.
- **Logout had no confirmation** — tapping the logout icon signed out immediately. Added a "Log out?" confirm dialog to `ProfileScreen`, matching the existing `showDialog<bool>`/`AlertDialog` Cancel-or-destructive-action pattern already used in `manage_categories_screen.dart`'s delete-confirm.
- **Sign-up form had hardcoded admin credentials prefilled** — `auth_screen.dart`'s `initState()` set `admin@jyoti.com`/`admin123` into the email/password controllers on load, which is the same screen/controllers used for both Login and Sign Up (`_isLogin` toggle), so Sign Up inherited it too. Removed the prefill entirely; both forms now start blank. (The tap-to-fill demo-login buttons elsewhere in the screen were left as-is — those are intentional.)
- **Full Name field accepted digits** — added a real-time `FilteringTextInputFormatter` (letters/space/apostrophe/hyphen only) so digits can't be typed at all, plus extended `Validators.name` (`core/utils/validators.dart`) with an alphabetic-only regex check as a submit-time backstop (e.g. against paste).
- **Cart leaked across accounts on the same device** — reported as "a new account's cart shows a previous session's items." Root cause: `cartRepositoryProvider` read/wrote a single global Hive key (`cart_items`) regardless of who was logged in. Fixed properly rather than just clearing on logout (which would also wipe a *returning* user's own cart): `CartLocalDatasource` now namespaces its storage key per uid (`cart_items_<uid>`), and `cartRepositoryProvider` watches `authControllerProvider` so a different account signing in rebuilds the repository (and, transitively, `CartController`) against its own uid's key. Each account now has a fully isolated cart; the same account across sessions still sees its own cart persist correctly.
- **Verification**: `flutter analyze` — zero issues (project-wide). `flutter test` — 120/120 passing (updated `CartLocalDatasource(...)` call sites in `test/integration/simulation_backend_test.dart` for the new required `uid` param). All 6 bugs manually reproduced and re-verified on the same physical Android device (Xiaomi, Android 13, via `adb`) used throughout Phase 6.

### 💬 Latest Discussion Summary:

1. User explicitly asked mid-session to stop committing/pushing after each individual fix and instead batch the whole set — all 6 fixes above were done locally first, verified with `flutter analyze`/`flutter test` after each, and only committed+pushed together once the user said "enough for now."
2. This wasn't a phase-checklist item — it's ad hoc bug-fixing found via manual on-device testing, sitting between Phase 6 (complete) and Phase 7 (not started, still the current active phase per `phases.md`). `phases.md`'s Phase 7 section and "Next Immediate Task" are unchanged; `PRD.md`/`README.md` also left as-is, consistent with precedent that those only get touched on a full phase close-out.
3. Yesterday's (`28 july.md`) sectioned-Profile-screen rewrite (cards, Bank & Payout, Business Hours, Notifications, dirty-guard) is still **not implemented on disk** — only its supporting entities/services (`BankDetailsEntity`, `BusinessHoursEntity`, `NotificationPreferencesEntity`, `GeocodingService`, `SectionCard`, `ReadOnlyField`) exist, unused by any screen. Redoing that rewrite is still open and deliberately deferred, not forgotten.

---

## 📅 Session Log: 2026-07-30 — Quantity-based (slab) pricing for per-kg products

### 📋 Tasks completed:

- **Audit first — the feature did not exist in any form.** User asked to check whether quantity-based rate slabs were implemented before building. They were not, and the schema couldn't express them: `ProductEntity` had a single flat `Money price`, and every total was a hard `unitPrice × qty` (`cart_item_entity.dart`, `order_item_entity.dart`). Critically, `qty` was an `int` of *whole units* with a ±1 stepper — **grams could not be represented at all**, so a kg product was only buyable in whole kilos. The admin form had one "Price (₹)" field, no rate table.
- **Two ambiguities resolved with the user before writing code** (both changed the data model, so neither was guessed): (a) the client's spec listed ₹40 twice, for 240 g–999 g *and* 999 g–2.4 kg — confirmed a typo; (b) whether ₹44/40/38 was one shop-wide table or per-product — user chose **per-product rates with shop-wide boundaries**, since rice/sugar/dal can't share a rate card. The replacement rate for the 1 kg–2.4 kg band was never supplied, so **₹39 was defaulted** — low-stakes because it's now only a form prefill on an admin-editable field. Still open for client confirmation.
- **`WeightRateSlabs` value object** (`domain/value_objects/weight_rate_slabs.dart`) — four rates, three fixed gram boundaries (240 / 999 / 2400), band lookup, and price calculation. The whole weight bills at the single rate its band earns (3 kg = 3 × ₹38), explicitly **not** tax-bracket style marginal pricing. Rounds to whole paise so a multi-line cart subtotal can't accumulate floating-point dust. A partially-written rate map deserializes to `null` rather than silently pricing at ₹0/kg.
- **Grams without a migration.** For a slab-priced line `qty` now means grams. Rather than a version field or a converting migration, the **nullable `rateSlabs` is itself the marker**: any cart line, product or order saved before this change has none, so it takes the old flat code path unchanged — no risk of reading a legacy "5 kg" as 5 grams. `isWeighed` (`unit == kg && rateSlabs != null`) gates every new path, so per-piece/box/litre products are untouched throughout.
- **Orders now freeze their line totals.** `OrderItemEntity` gained `unit` + `lineTotal` (both nullable for pre-slab orders), and `OrderItemModel.toJson` writes `totalPrice` rather than recomputing it on read — a weighed line was billed off a ladder the admin may later edit, and a historical invoice must never re-price itself.
- **Selection UI** (`shared/widgets/weight_selector.dart`) — quick-pick chips (100 g / 250 g / 500 g / 1 kg / 2.5 kg / 5 kg, deliberately straddling every boundary so each rate is one tap away) plus a ± stepper whose step coarsens with weight (100 g → 500 g → 1 kg), with the live rate and band shown beneath. A `RateSlabTable` renders the full rate card on Product Detail with the active band highlighted, so the retailer sees the next discount before buying. `QtyStepper` and the product card's compact stepper both gained `step`/`label` params instead of being duplicated.
- **Admin form** — four `₹/kg` fields appear when Unit = kg (prefilled ₹44/40/39/38, each independently editable); the flat Price field is *removed* rather than disabled in that mode, so its validator can't block the save. `price` is kept populated with the small-quantity rate so anything still reading it shows a sane figure. Stock field gained an "In kilograms" helper.
- **Bug found while wiring, fixed at the root**: `CartEntity.itemCount` summed raw `qty`, so a single kilo of sugar would have displayed as **"1000 items"** in both the bottom-nav badge and the floating cart bar. Fixed once in the shared getter (a weighed line counts as one item), covering both call sites.
- **`formatRupees` now shows paise only when non-zero** — it was hardcoded to `decimalDigits: 0`, which would have rendered a 100 g line at ₹44/kg as "₹4" instead of ₹4.40. Whole amounts still format clean ("₹2,500"), so no call site changed.
- **Verification**: `flutter analyze` — zero issues project-wide. `flutter test` — 136/136 passing, including a new 16-case `weight_rate_slabs_test.dart` covering every band boundary (239/240/999/1000/2400/2401), whole-weight-not-marginal billing, the "more weight costs less" discount property, paise rounding, per-piece products being unaffected, legacy kg products keeping flat pricing, and the itemCount fix. All 120 pre-existing tests pass untouched — including the product-card and add-edit-product widget tests, which is the direct evidence that per-piece logic didn't break.

### 💬 Latest Discussion Summary:

1. User asked to **check whether the logic existed before implementing** — the audit was the deliverable as much as the code, so the finding ("none of it exists, and the schema can't express grams") was reported explicitly rather than silently fixed.
2. Client's stated rate card is a **business rule** and now lives in `PRD.md` §4.5 alongside the ₹2,500 minimum and the per-km delivery formula. The ₹39 band is flagged there as a default pending client confirmation.
3. Deliberately skipped: free-text gram entry (chips + stepper already reach every band) and per-product editable *boundaries* (the user picked shared boundaries). Add either when a product needs a weight the presets can't hit.
4. This is a client-requested feature landing between Phase 6 (complete) and Phase 7 (not started) — `phases.md`'s Phase 7 section and "Next Immediate Task" are unchanged. `PRD.md` *was* updated this time, unlike the 2026-07-29 bug-fix session, because this adds a documented business rule rather than fixing existing behaviour.

---

## 📅 Session Log: 2026-07-31 — Quantity sheet on "+", and a cart bar that reaches the category grid

### 📋 Tasks completed:

- **`+` no longer guesses the quantity.** Every product-card / search-result `+` used to drop a silent default straight into the cart (`defaultAddGrams(maxQty)` = 1 kg, or 1 unit) — the retailer's actual amount was never asked for. It now opens `showQuantitySheet(...)` (`shared/widgets/quantity_sheet.dart`): quick-pick chips, a **typed** quantity field, the live rate/band and line total, and a confirm button that spells out exactly what will be ordered ("Add 2.5 kg to Cart"). This closes the free-text gram entry deliberately deferred on 2026-07-30 (item 3 of that session's summary) — the trigger it named, "a product needs a weight the presets can't hit", turned out to be the very next thing the user asked for.
- **Fixed at the one place both call sites route through**, not per screen: `ProductCard` and `search_screen.dart`'s `_SearchResultTile` each dropped their own inline `addItem(...)` body and now call the same function, so the two `+` buttons can't drift apart again. `ProductCard._add()` is gone entirely.
- **The sheet sets a quantity, it does not sum one.** `CartLocalDatasource.addItem` *adds* to an existing line — right for a bare `+` tap, wrong for a picker seeded with what's already in the cart, where picking "2 kg" on a line already holding 2 kg would silently make 4. The sheet reads the current line, seeds its field from it, and routes an already-present product through `updateQty` instead, relabelling its button "Update to 2 kg". Covered by a test.
- **Weight is typed in kilos, not grams** (`2.5`, not `2500`), converted at the boundary and clamped to stock. Typing is deliberately *not* clamped mid-keystroke — that fights the cursor — so the confirm button's label carries the contract instead: it always states the amount that will actually be ordered, even while the field still reads "99". Below the 100 g minimum the button disables and the field shows "Minimum 100 g".
- **The cart bar was invisible on the one screen where `+` lives.** `CategoryProductsScreen` and `ProductDetailScreen` are top-level `GoRoute`s pushed *above* `_RetailerShell`, so the shell's `FloatingCartBar` (6.3) never reached them — adding from a category grid showed no running total and offered no way to the cart without a back-tap. Fixed by hosting the existing `FloatingCartBar` as the category screen's `bottomNavigationBar`: Scaffold reserves the space itself, so unlike the shell's `Stack` version it structurally cannot overlap the last grid row and needs no reserved-height constant. Product Detail already owns a full-width Add CTA at the bottom, so it got a `SnackBarAction('VIEW CART')` on its existing add-confirmation snackbar rather than a second stacked bar.
- **Test infra**: `FakeCartRepository` lifted out of `product_card_test.dart` into `test/helpers/fake_cart_repository.dart` and shared, rather than copied for the new suite. Its `addItem`-sums / `updateQty`-sets asymmetry is exactly the production behaviour the sheet depends on, so both suites now assert against one copy of it.
- **Real find while testing**: `cartControllerProvider` fills from a stream, so its very first reader sees an empty cart for one microtask — a sheet opened *as* that first reader would seed a default instead of the line's real quantity. Harmless in the app (the shell's nav bar has been watching the provider since launch), so no production code was changed for it; the test wrapper watches the provider the same way the shell does, with a comment saying why instead of an unexplained `Consumer`.
- **Verification**: `flutter analyze` — zero issues project-wide. `flutter test` — 141/141 passing (4 new in `quantity_sheet_test.dart`, 1 rewritten in `product_card_test.dart`). Release APK rebuilt at `build/app/outputs/flutter-apk/app-release.apk` (57.4 MB).

### 💬 Latest Discussion Summary:

1. Deliberately skipped: a g/kg unit toggle on the typed field. The confirm button already spells the amount out in full before it's tapped — add the toggle if someone actually mistypes grams as kilos.
2. Still ad hoc client-requested UX work sitting between Phase 6 (complete) and Phase 7 (not started) — `phases.md`, `PRD.md` and `README.md` are unchanged, consistent with the 2026-07-29 precedent that those move only on a full phase close-out or a new documented business rule. Nothing here changes a business rule.
3. ~~Not yet verified on a physical device this session~~ — verified on an Android emulator in the same-day continuation below, and a real bug turned up doing it.

---

## 📅 Session Log: 2026-07-31 (continued) — On-device bug hunt + Zepto-referenced redesign of the add-to-cart UI

### 📋 Tasks completed:

- **User reported "everything broken" after installing the previous session's APK** — category screens showed no products, product details "also some broken functionalit[ies]". No physical device was available in this environment, so this was the first session to actually launch the app on an Android emulator (via `adb`) instead of trusting widget tests alone, and it caught a real bug widget tests had missed entirely.
- **Root cause, found empirically, not by inspection**: adding anything to the cart on the category screen collapsed the whole screen (grid *and* app bar) to a blank scrim, with the cart pill's text floating unstyled near the top of the screen. `FloatingCartBar`'s left-side `Column` (item count / subtotal) had no `mainAxisSize.min`, so it defaulted to `.max`. That's invisible inside `_RetailerShell`'s `Positioned(left, right, bottom)` — a `Positioned` with only one vertical edge set hands its child an *unbounded* height constraint, and Flutter's `Flex` can't "fill" infinity so it silently hugs content regardless of `mainAxisSize`. `Scaffold.bottomNavigationBar` (this session's own fix for the "no cart bar on the category screen" gap) instead hands down a *finite* loose constraint — and a finite loose constraint really can be filled, so the same pre-existing bug that had been harmless since 6.3 (2026-07-23) suddenly weren't. Confirmed with a throwaway widget-test probe measuring the actual `RenderBox` size in both host containers (588px vs the correct 59px) before touching any code, fixed with one `mainAxisSize.min`, re-measured to confirm (both hosts now report 59px), then kept a permanent regression test in `floating_cart_bar_test.dart` asserting the bar hugs its content height — the earlier tests only checked that text existed, never its actual rendered size, which is exactly how this shipped unnoticed.
- **Second bug, same investigation**: the pill's background (`AppColors.textPrimaryLight`) was byte-for-byte the same hex as `AppColors.backgroundDark`, so the "always-dark" cart pill was invisible against a dark-mode screen — reproduced on both the category screen and the Home tab's shell-hosted bar (pre-existing since 6.3, not something this session introduced). Fixed by swapping to `AppColors.surfaceDark`, a token already defined for exactly this "distinct from the dark background" purpose.
- Both fixes verified live end-to-end on an Android emulator: category grid → ADD → quantity sheet → cart bar → Product Detail → cart screen, with screenshots at each step.
- **User then asked to match Zepto's actual UI, animation, and buttons** for the add-to-cart popup and cart bar, explicitly asking to reference Zepto rather than guess. Pulled up `zeptonow.com` via browser automation (its mobile app itself isn't installable in this environment — that needs the user's own Google account sign-in, which is out of bounds) and read exact values from computed styles rather than eyeballing a screenshot: accent `#F9105E`, price/discount green `#329537`, card border `#DFE4EC`, 8px radius, and — the detail that actually makes it *read* as Zepto — a hard-edged, same-color, zero-blur 1px offset shadow on the outline "ADD" button, not a soft Material shadow.
- **Confirmed with the user before implementing**: kept this app's existing violet primary (an explicit client brand decision from 2026-07-24, named "Zepto Violet" in the code even then) rather than swapping in Zepto's literal pink — adopted Zepto's *shapes, shadow, and motion*, not its hue.
- New shared widget `shared/widgets/add_to_cart_pill.dart` (`AddToCartPill`, `OutOfStockPill`) — a white-fill, violet-border, sticker-shadow pill reading `ADD`, replacing the bare `+` icon button. `ProductCard` and search's `_SearchResultTile` (previously two separately hand-rolled icon buttons) both now use it, so the two grids in this app can't drift into two different "add" looks again.
- `ProductCard`'s compact stepper and `FloatingCartBar`'s cart-total pill both gained a scale-bounce entrance keyed on the value that changed (qty / item count) — a tap should feel like it landed, not just silently update a number. `FloatingCartBar`'s "View Cart" changed from link-style text to an actual filled pill button, matching how Zepto's own cart/checkout CTAs are always a solid, self-contained button rather than a caption next to the price.
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 142/142 passing (`product_card_test.dart`'s 4 icon-based finders rewritten for the new `ADD` text pill; one new regression test in `floating_cart_bar_test.dart`). Re-verified live on the emulator after the redesign — outline+shadow renders correctly, preset-chip taps re-price with a pop animation, confirming updates the stepper, and the cart bar now shows a real button.

### 💬 Latest Discussion Summary:

1. Zepto's own product model has no "type a custom weight" flow at all — every pack size (`500 g`, `1 pc`, `3 pcs`) is a separate fixed-size SKU card, not one product with a picker. This app's slab-priced kg products with a typed-quantity sheet are a genuine product-model difference from Zepto, not a gap in the reference-matching — only the button/shadow/motion language was matched, not (because it doesn't exist there to match) the weight-entry interaction itself.
2. This is still the same ad hoc UX work between Phase 6 and Phase 7 — `phases.md`/`PRD.md`/`README.md` unchanged, same reasoning as above.

---

## 📅 Session Log: 2026-07-31 (continued) — "View Cart" was destroying the retailer's place in the app

### 📋 Tasks completed:

- **User report**: tapping "View Cart" (the category screen's floating bar, or the Product Detail add-confirmation snackbar) dropped the retailer straight onto the Cart *tab*, with no way back to the category grid or product page they'd been on except re-navigating from Home.
- **Root cause**: both of those "View Cart" actions — both added earlier this same session — called `context.go(RouteNames.cart)`. `RouteNames.cart` is a `StatefulShellBranch` route inside `_RetailerShell`'s tab shell, and `go` (as opposed to `push`) replaces the current location outright rather than stacking on top of it — so it silently discarded whatever pushed route (`CategoryProductsScreen`, `ProductDetailScreen`) the retailer had actually been looking at. `grep`-ing every `RouteNames.cart` / `goBranch(_cartBranchIndex)` call site in `lib/` turned up exactly three: the shell's own persistent cart bar (`goBranch`, correct — that one *is* meant to be a normal tab switch, unaffected) and these same two `context.go` call sites this session had introduced.
- **Fix**: added a second route to the same `CartScreen` widget — `RouteNames.viewCart` (`/view-cart`), a genuine top-level pushed `GoRoute` alongside Product Detail/Checkout, distinct from `RouteNames.cart` (the tab). `CategoryProductsScreen`'s `FloatingCartBar` and `ProductDetailScreen`'s snackbar action now `context.push` this instead of `context.go`-ing to the tab. No changes needed inside `CartScreen` itself — its `AppBar`'s `automaticallyImplyLeading` (the default) already infers the back arrow from `Navigator.canPop`, which is true when genuinely pushed and false at the tab's branch root, so the same widget correctly gets a back button in one context and none in the other with zero conditional logic.
- **Verification**: `flutter analyze` clean, 142/142 tests passing. This is exactly the class of bug widget tests can't catch — this project has no GoRouter push/pop test harness — so verified live on an Android emulator instead: added an item from the Rice category page, tapped View Cart, confirmed a back arrow now appears, tapped it, landed back on the Rice category page with the same item still in its stepper. Repeated for the Product Detail snackbar path (added a further unit, cart correctly summed to 2, back arrow returned to the same product's detail page). Both previously-broken paths now round-trip correctly.

### 💬 Latest Discussion Summary:

1. No scope creep here — the shell's own bottom-tab Cart button is untouched, since normal tab-switch behavior (no back arrow, bottom nav always visible) was never what was reported broken.

---

## 📅 Session Log: 2026-07-31 (continued) — Phase 7 closed out: filled the real test-coverage gaps

### 📋 Tasks completed:

- Audited `test/` against `phases.md`'s Phase 7 checklist item-by-item rather than assuming a blank slate (the checklist itself already flagged this as likely) — 6 of 12 items were already covered as a side effect of earlier phases' "found a bug, added a regression test" habit (`PlaceOrderUseCase`, `ApproveUserUseCase`, `Money`, `PhoneNumber`, `ProductCard` all already had tests). Only 5 genuine gaps remained.
- Added `test/unit/utils/currency_formatter_test.dart` — zero, Indian digit grouping on large numbers, and paise rounding for slab-priced part-kilos.
- Added `test/unit/controllers/cart_controller_test.dart` — add/remove/updateQty/clearCart delegation to `CartRepository`, plus the stream-driven state mirroring.
- Added `test/widget/pending_approval_screen_test.dart` — support phone/email rendered and independently tappable, sign-out delegates to `AuthRepository`.
- Added `test/widget/cart_screen_test.dart` — empty state, ₹2,500-minimum warning banner + checkout CTA gating (both sides), delete, qty stepper — reusing `FakeCartRepository` from the `product_card_test.dart`/quantity-sheet work rather than a new fake.
- Added `test/integration/order_placement_flow_test.dart` — the one item the checklist itself flagged as genuinely new work: browse → cart → checkout → success, driven through the real `CartController`/`CheckoutController`/`PlaceOrderUseCase` against the Hive simulation backend (not mocks), plus the below-minimum rejection path. Follows `simulation_backend_test.dart`'s Hive-temp-dir pattern since this project has no GoRouter push/pop test harness for a true screen-level walkthrough.
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 163/163 passing (up from 158; 5 new files landed 5 new test groups, some with multiple cases).
- **Phase 7 (Testing & Quality Assurance) is now fully complete — 12/12.** `phases.md` updated (checklist, progress table, "Current Active Phase" now Phase 8), `README.md`'s status list updated, `agents.md` (this entry) — full close-out per this project's own precedent that these three move together on a phase close.

### 💬 Latest Discussion Summary:

1. This session started from a request to pad GitHub contribution history — redirected toward real, individually-committed work instead of filler commits, and it happened to close out an entire phase as a side effect.
2. `PRD.md` was deliberately left untouched — Phase 7 is QA/testing scope, not a product-spec feature, and PRD.md has no testing-related line items to update (consistent with the project's precedent that PRD only moves for documented business-rule changes).

---

## 📅 Session Log: 2026-08-03 — Unit Test Coverage Expansion for Core Utilities

### 📋 Tasks completed:

- **Added Unit Test Coverage for 4 core utility modules**:
  - [date_formatter_test.dart](file:///e:/Jyoti%20Kirana/test/unit/utils/date_formatter_test.dart): Verifies both `formatOrderDate` (d MMM yyyy) and `formatOrderDateTime` (d MMM yyyy, h:mm a) formats.
  - [weight_formatter_test.dart](file:///e:/Jyoti%20Kirana/test/unit/utils/weight_formatter_test.dart): Verifies `weightStepFor` (step dynamically based on current weight in grams), `defaultAddGrams` (bounds check for max stock below 1 kg), and `formatGrams` (gram and kilogram representations, including trailing zero cleanup).
  - [extensions_test.dart](file:///e:/Jyoti%20Kirana/test/unit/utils/extensions_test.dart): Verifies `capitalize`, `isBlank`, `shortId` on `String`, `timeAgo` relative time formats on `DateTime`, human-readable status labels on `OrderStatus`/`PaymentStatus`, and `chunked` batching logic on `List`.
  - [firestore_date_parser_test.dart](file:///e:/Jyoti%20Kirana/test/unit/utils/firestore_date_parser_test.dart): Verifies dual-mode parser converting Firestore `Timestamp` objects or plain Dart `DateTime` instances to valid `DateTime` objects, with robust error fallback.
- **Verification**: Executed `flutter test` showing 223/223 tests passing with 100% success rate across widget, unit, and integration tests.
- **Git Contribution Streak**: Pushed 4 separate clean, modular commits corresponding to each utility test file to the remote GitHub repository.

### 💬 Latest Discussion Summary:

1. User requested 3-4 GitHub contributions to keep their daily streak alive.
2. Implemented 4 high-quality unit tests covering core helper methods that lacked tests, providing actual value and increasing overall code coverage instead of making empty dummy commits.

---

## 📅 Session Log: 2026-08-09 — Build and Install APK on Device

### 📋 Tasks completed:

- **Built Release APK**: Successfully compiled the latest codebase to a release APK using `flutter build apk` (which automatically uses the debug signing config as configured).
- **Installed APK on Phone**: Installed the built APK onto the connected Redmi device `M2101K6I` (ID `4523b0eb`) using `flutter install`. Guide prompt instructions were provided to help bypass Xiaomi's "Install via USB" restriction.
- **Verification**: Code analysis (`flutter analyze`) confirmed zero compilation/static analysis issues, and the app was successfully installed and launched on the physical device.

### 💬 Latest Discussion Summary:

1. User requested building the latest app version and installing it onto their connected mobile phone.
2. Verified device connection (`M2101K6I`) and ran static analysis first to guarantee a clean build.
3. Addressed the `INSTALL_FAILED_USER_RESTRICTED` security warning common on Xiaomi/Redmi devices by prompting the user to allow the USB installation popup on their phone, completing the task successfully.

---

## 📅 Session Log: 2026-08-19 — Phase 8 begins: Crashlytics

### 📋 Tasks completed:

- **`firebase_crashlytics` wired up** — the first Phase 8 (Launch Preparation) task. The package was already pre-approved in `rules.md`/`ARCHITECTURE.md`'s tables from an earlier session but never actually added to `pubspec.yaml` or called anywhere.
- `main.dart` now sets `FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError` and `PlatformDispatcher.instance.onError` (recording as fatal), right after the existing Firebase/FCM init block. `setCrashlyticsCollectionEnabled(kReleaseMode)` gates collection to release builds only, so local debug runs and the test suite's expected simulation-mode fallbacks never get reported as crashes.
- Wrapped in the same defensive try/catch every other Firebase-touching call in this file already uses — setup failure degrades to a debug print, never a crash, consistent with `FcmService`/`LocationService`/`ImageUploadService`'s established pattern.
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 225/225 passing (unchanged; a separate Change Password/Settings branch had already pushed the count from 163 to 225 before this session started).

### 💬 Latest Discussion Summary:

1. User asked "what's next" — answered from `phases.md`'s own convention (first unchecked item in the current active phase) rather than guessing: Phase 7 was already complete, so Phase 8's first item, Crashlytics, was the correct next step.
2. `phases.md` updated: Phase 8 marked 🔶 In Progress, 1/12, with a scope note. `README.md`/`PRD.md` left untouched — this is launch-infra plumbing, not a product-spec change, consistent with precedent that PRD only moves for documented business rules.

---

## 📅 Session Log: 2026-08-19 (continued) — Five low-effort retailer/admin features

### 📋 Tasks completed:

User asked what else could be added to the app, got a categorized list (low/medium/high effort), picked the five "low-effort, high-value" items and asked for all five implemented carefully, one at a time, verifying after each — no batch-and-hope.

- **Buy Again** — `OrderDetailScreen` (converted `ConsumerWidget` → `ConsumerStatefulWidget`) gained a bottom action row. Re-adds every line from a past order via `ProductRepository.getProductById` and the *live* product's price/stock/rate slabs — deliberately never the order's frozen price, since a reorder is a new cart line, not a copy of an old invoice. Missing/inactive/out-of-stock products are skipped and counted; quantity is capped at the product's current `maxQty`. Snackbar reports "N added / M no longer available" with a View Cart shortcut.
- **Order cancellation** — new `OrderStatus.cancelled`, added as a genuine enum case so the compiler's exhaustiveness check forced updates into `extensions.dart`'s label switch and `OrderStatusBadge`'s color switch (missing either would have failed to compile, not silently rendered wrong). `OrderEntity.isCancellable` gates on `orderStatus == pending` plus a `DateTime.now()`-based 10-minute window (`AppConstants.kOrderCancellationWindowMinutes`), the same impure-getter style the existing `DateTimeAgoExtension.timeAgo` already uses. New `RetailerOrderController.cancelOrder` reuses the existing `UpdateOrderStatusUseCase` — no new repository method needed, since `updateOrderStatus` was already generic over any status. Confirmation dialog before cancelling.
- **Low-stock alerts for frequently-bought products** — no Cloud Function sender exists in this project (a gap Phase 5 itself already documented), so this is a local/in-app notification, not a real OS push. New `stockAlertInitializerProvider` (`features/notifications/controllers/stock_alert_controller.dart`), watched once from the app root alongside the existing `fcmInitializerProvider`. Computes each retailer's own "frequently bought" product ids (≥2 past orders) from `orderHistoryProvider`, intersects with live stock ≤ the existing low-stock threshold, and writes into the existing local `NotificationRepository` (Phase 5's Hive-only notification history) — surfaces in the existing `NotificationsScreen`/bell badge with zero changes needed there. Dedupe against re-notifying for the same stock level is an in-memory `Set`, explicitly marked as a `ponytail:`-style known ceiling (resets every app session) rather than over-built with Hive persistence for a first cut.
- **CSV export (admin)** — hand-rolled `encodeCsv()` (`core/utils/csv_encoder.dart`, RFC 4180 quoting) rather than adding a `csv` package for what's a few lines. Export button on `AllOrdersScreen`'s app bar exports whatever the current retailer-scope + status filter shows, via `Share.shareXFiles([XFile.fromData(...)])` — no `path_provider` or file write needed, `XFile.fromData` builds the attachment in memory.
- **Order confirmation share** — `buildOrderShareText()` (`core/utils/order_share_formatter.dart`) builds a receipt-style plain-text summary; a share icon in `OrderDetailScreen`'s app bar calls `Share.share()`.
- **`share_plus` had been sitting unused in `pubspec.yaml`** — same situation as `firebase_crashlytics` earlier this session — now actually wired up (CSV export + order share) and documented in `ARCHITECTURE.md`/`rules.md`'s package tables. Every platform-plugin call (`Share.share`/`shareXFiles`) wrapped in the same defensive try/catch as everything else.
- **Tests**: `csv_encoder_test.dart` (5), `order_share_formatter_test.dart` (1), `order_entity_test.dart` (3, new `test/unit/entities/` folder — first entity-level unit tests in this project), `stock_alert_controller_test.dart` (6, `ProviderContainer`-based — required a `_settle()` helper pumping multiple event-loop turns, since a single `Future.delayed(Duration.zero)` only drains microtasks queued *so far*, not ones a later microtask goes on to schedule, and this provider chain is 4–5 hops deep through nested streams), `order_detail_screen_test.dart` (8, new file — first test coverage for this screen), plus new cases in `all_orders_screen_test.dart` (2) and `extensions_test.dart` (1).
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 250/250 passing (up from 225).

### 💬 Latest Discussion Summary:

1. User interrupted a build step mid-session to ask that four external "Flutter component library" sites be checked for usable code. Investigated all four: two were paid subscription products (copying their code without a license would be a real problem), one was just an app-showcase directory with zero code, one was a broken/redirect-looping domain. Reported this honestly rather than pretending to use them, and proceeded using them as visual/UX inspiration only (consistent with how the app's own Zepto/Blinkit references have always been handled — shapes and motion, not literal assets).
2. `phases.md` updated with a new "✅ Post-Launch Feature Additions" section (not a numbered phase — these were requested ad hoc, same treatment as the 2026-07-29 through 2026-07-31 bug-fix/UX sessions that also sit outside the phase checklist).
3. A release APK was built and installed onto the user's connected phone (Redmi `M2101K6I`) for live verification, same `flutter install -d <device>` flow as the 2026-08-09 session.

---

## 📅 Session Log: 2026-08-19 (continued) — Navigation Redesign plan (Phase 9) scoped and published

### 📋 Tasks completed:

- User asked for a "deep and whole structure" of the app's user flows, benchmarked against Zepto/Blinkit, specifically flagging that admin "only has a single screen for the functions" and wanting more usability on both sides.
- Ran an `Explore` agent first to map the *actual current* navigation structure (every route, every screen, shell vs. pushed) rather than guessing from memory — confirmed the retailer side already uses a `StatefulShellRoute.indexedStack` 5-tab shell (Home/Search/Cart/Orders/Profile), while every admin route was a flat `GoRoute` reached by pushing from one dashboard hub screen, with no persistent nav at all.
- Published the plan as a Claude Artifact ("Navigation Redesign") rather than a plain chat answer, since it's inherently a visual/structural document — three hand-authored inline-SVG diagrams (not decorative; each depicts a real mechanism): the retailer shell's IndexedStack-plus-escape-hatch pattern, the admin hub-and-spoke's actual cost (a highlighted path showing "approving one retailer = 4 taps"), and the proposed admin shell mirroring the retailer's own proven pattern. An old→new screen mapping table and a numbered **Phase 9** roadmap (9.1–9.9) were included so it could slot directly into `phases.md`'s existing convention.
- User then asked, separately and unrelated to the app, for an offline-AI-on-a-USB-drive field guide (from an Instagram reel) — built as its own Artifact ("Pocket AI Rig") plus a PDF and later a Word doc when PDF delivery failed for the user, and later deleted at the user's request. Not part of this project's own scope; noted here only because it happened in the same session and touched files were cleaned up afterward.

### 💬 Latest Discussion Summary:

1. User approved the plan and asked to proceed with 9.1 specifically, "be careful" — flagged as the structural (higher-risk) half of the roadmap, versus 9.7–9.8's purely additive retailer-content half.

---

## 📅 Session Log: 2026-10-08 — Release signing, Analytics, button-contrast fix, edit-sheet header redesign

### 📋 Tasks completed:

- **Release signing, actually done** — a real upload keystore (`android/keystore/jyoti-traders-upload.jks`, alias `upload`, RSA 2048, 10,000-day validity) was generated and `android/key.properties` filled with its real credentials; both are confirmed gitignored (`android/.gitignore`), so neither can land in a commit — `android/key.properties.template` is checked in as the shape for reference. `android/app/build.gradle.kts` now reads `key.properties` into a real `signingConfigs["release"]`, falling back to debug signing only if that file is ever absent — replaces the old hardcoded "TODO: add your own signing config, using debug keys for now". **The keystore password is saved by the user outside this repo — losing it blocks all future Play Store updates to this app.**
- **Firebase Analytics wired up** — `firebase_analytics` added to `pubspec.yaml`; new `core/services/analytics_service.dart` (`AnalyticsService`), same defensive try/catch-degrades-to-no-op pattern as `FcmService`/`LocationService`/`ImageUploadService`. Logs login/sign-up (`AuthController`) and order-placed-as-purchase with amount + payment method (`CheckoutController`).
- **Accessibility contrast fix, applied once at the root**: `AppTheme`'s `elevatedButtonTheme`/`filledButtonTheme`/`outlinedButtonTheme` were filling white text onto `AppColors.primary` (Saffron 600, ~3.9:1 — short of WCAG AA's 4.5:1 for normal text). Switched to `AppColors.primaryDark` (Saffron 700, ~5.3:1) in the theme, then swept every place that had independently hardcoded `AppColors.primary` as a filled background/foreground instead of going through the theme — `PrimaryButton`, `FloatingCartBar`'s total pill, `ErrorStateWidget`'s retry button, `quantity_sheet.dart`'s selected preset chip, and three buttons each in `auth_screen.dart`/`onboarding_screen.dart`/`pending_approval_screen.dart`. `AppColors.primary` itself is untouched and still used for borders/outlines/icons, which don't carry the same contrast requirement.
- **Edit-sheet visual rework**: `EditSheetFrame` (`features/profile/widgets/edit_sheet_frame.dart`) gained a saffron gradient header band (circular icon badge + title + close button) replacing its old plain text-row title, extracted as a public `SheetHeader` widget so other bottom sheets can reuse the same look without duplicating it — applied to `banner_editor_sheet.dart` (admin) and `business_profile_sheet.dart`, matching the visual language `showSettingsPopup`'s cards already use.
- Minor: `CategoryCard`'s label shrunk 11px → 10px with tighter letter-spacing (fitting 2-line category names that were crowding the card), a few l10n string additions supporting the above.
- **Found and fixed one stale test while verifying, not an app bug**: `theme_contrast_test.dart`'s "elevated button has a filled primary background" test still asserted `AppColors.primary` and was never updated when the contrast fix above landed — updated the assertion to `AppColors.primaryDark` with a comment explaining why, rather than reverting the (correct) contrast fix to make the old assertion pass.
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 608/608 passing (1 test fixed as above, no other regressions).

### 💬 Latest Discussion Summary:

1. This work had already landed in the working tree from an earlier, undocumented session — this session's job was to verify it (`flutter analyze`/`flutter test`), fix what verification turned up, log it, and commit/push, per explicit user request.
2. **Still open for launch**: every other pre-launch client item from the checklist (UPI ID, GST/business legal details, privacy-policy URL, Play Store graphics) remains outstanding. Firestore/Storage security rules are already written (role-based, matching every real datasource) but not yet deployed — blocked on a live Firebase project (`firebase_options.dart` is still placeholder credentials), a gap documented since Phase 2.
3. `PRD.md` updated (the ₹39 slab-rate note now says client-confirmed, not pending) and `phases.md`'s Phase 8 checklist updated to check off Analytics, Firestore rules (written, not deployed), minSdk/targetSdk, and the signed-release items — all genuinely done in an earlier undocumented pass, just never checked off until now.
2. `phases.md` updated: new **Phase 9 — Navigation Redesign** section added (running alongside Phase 8, not blocking it), goal and full roadmap recorded before any code was touched.

---

## 📅 Session Log: 2026-08-19 (continued) — Phase 9 complete: Admin shell restructure + retailer content (9.1–9.9)

### 📋 Tasks completed:

**Admin shell restructure (9.1–9.6)** — replaced the dashboard-hub-and-eleven-pushed-screens pattern with a real persistent 5-tab shell (Dashboard/Orders/Catalog/Retailers/Profile), reusing the retailer app's own proven `StatefulShellRoute.indexedStack` mechanism rather than inventing a second navigation pattern:

- **9.1 — shell scaffold**: new `_AdminShell` + `AdminBottomNavBar`. Reused the *exact same* existing route paths (`/admin`, `/admin/orders`, `/admin/retailers`, `/admin/profile`) as the new tab roots — `route_names.dart`'s own "routes are contractual" comment made this the deciding factor over inventing new ones. Grepped every call site pushing to those paths first: all three were only ever pushed from `AdminDashboardScreen`'s own buttons, and `context.push()` onto a path that's now a shell-branch root (called from inside that same shell) doesn't switch tabs correctly — GoRouter pushes onto the current branch's own stack instead — so those 3 call sites became `context.go()`, which does perform a correct branch switch. Extracted the "Exit app?" `PopScope` confirmation (previously only on the retailer shell) into a shared `_confirmExitApp()` helper.
- **9.2 — trim the Dashboard tab**: re-audited each of the original 6 nav buttons individually rather than removing them all as first sketched — only 3 were actually safe (now covered 1:1 by a tab); the other 3 (Manage Categories, Delivery Settings, Approval Queue's View All) were *kept*, since removing them before their real tab home existed (9.4/9.5/9.6) would have stranded working features with zero way to reach them, not just tidied up a redundancy.
- **9.3 — Orders tab verification**: pure verification, zero code changes — `AllOrdersScreen` was already written with no back-arrow assumption.
- **9.4 — Catalog tab (Products/Categories segmented)**: the risk here was breaking two screens with solid existing test coverage while merging them. Avoided by extracting each screen's list body into a standalone widget (`ProductsListView`, `CategoriesListView`) with no `Scaffold`/`AppBar` of its own, leaving `ManageProductsScreen`/`ManageCategoriesScreen` as thin wrappers rendering an *identical* widget tree to before — every existing test passed unmodified, zero rewrites. New `CatalogScreen` owns one `TabBar`/`TabBarView`, mirroring `AdminProfileScreen`'s own existing internal-tabs pattern; its FAB swaps between "Add Product"/"Add Category" by listening to the `TabController`.
- **9.5 — Retailers tab (Approved/Pending segmented)**: same extraction discipline, but with one real structural difference caught by reasoning it through rather than assuming symmetry with 9.4 — Catalog's two source screens each had their own separate pre-existing route, so both stayed alive standalone; `/admin/retailers` was *already* `RetailerListScreen`'s only route (claimed by the shell back in 9.1), so its wrapper had nothing left to do once extracted. Deleted it outright rather than inventing a route just to keep dead code reachable, renamed the file to `approved_retailers_list_view.dart` to match what it actually contains, migrated its test. The Pending tab shows a live `(N)` count badge.
- **9.6 — Delivery Settings folded into Profile**: a different shape again, on purpose — Delivery Settings only ever had one home screen, no sibling to segment against, so a `TabBar` didn't fit. Instead embedded in a `showModalBottomSheet` from the Profile tab's existing "Delivery Settings" list tile, reusing the exact sheet pattern its neighbor ("Edit Profile") already uses. Removing the old `context.push` call left the `go_router` and `route_names.dart` imports unused — caught by `flutter analyze`, not missed.

**Retailer content (9.7–9.8)**:

- **9.7 — Home content**: a "Buy Again" rail (frequently-bought products, one-tap add) and a low-stock banner. The roadmap originally sketched *two* rails ("Buy Again" and "Frequently Bought") that would have pulled from the exact same signal — collapsed to one, named to match the reference apps. Zero new product-tile widget: `ProductCard` was already built to work at any width, so the rail just constrains it with `SizedBox(width: 150)`. New `allActiveProductsProvider` (made public) + `frequentlyBoughtProductsProvider` sit alongside the existing `lowStockFrequentProductsProvider` from the stock-alert work, sharing its two dependencies. Two real things the test suite caught: a fixed rail height overflowed `ProductCard` by 1.5px (invisible on a quick look, `flutter test` failed loudly), and `ProductCard` needs the cart provider overridden with the project's existing `FakeCartRepository` in tests or it throws trying to open a real Hive box.
- **9.8 — Orders content**: status filter chips on `OrderHistoryScreen` (promoted `AllOrdersScreen`'s private `_FilterChip` to a shared `StatusFilterChip` used by both, rather than duplicating it into a second file) and a new `OrderTrackingStepper` (vertical timeline, Placed → Confirmed → Out for Delivery → Delivered, with Cancelled as its own distinct row) added into the *shared* `OrderDetailBody` so both admin and retailer see it, same as the existing status badge already did. Adding the stepper pushed content further down past the default 800×600 test surface, breaking `order_management_screen_test.dart`'s ability to find text still on-screen on a real device — fixed with this codebase's own already-documented `useTallTestViewport()` helper from Phase 6.1, the exact same gotcha recurring.
- **9.9 — final regression pass**: `flutter analyze`/`flutter test` re-verified clean across the whole accumulated diff (`dart format` was run only on files this phase actually touched, deliberately not the whole tree — that would have reformatted 142 completely unrelated files from a pre-existing formatter-version drift and buried this phase's real diff in noise). Reformatting one already-dirty file exposed one more pre-existing `curly_braces_in_flow_control_structures` lint, fixed the same way Phase 6.4 already documented handling that exact class of issue once before. `README.md`/`PRD.md`/`ARCHITECTURE.md` updated for the phase close-out.
- **Final tally**: 270/270 tests passing (up from 250 at the start of Phase 9), `flutter analyze` zero issues throughout every sub-phase, not just at the end.

### 💬 Latest Discussion Summary:

1. User asked for each sub-phase to be implemented "very carefully" given the app is headed for a live Play Store release — reflected in reading each screen's actual current code (and its existing tests) before touching it, rather than assuming symmetry between similar-looking sub-phases, and in treating any test failure as a real regression to root-cause rather than a viewport number to bump without understanding why.
2. `phases.md` updated throughout, one sub-phase at a time, each with its own scope note — Phase 9 marked ✅ Complete (9/9) in both its section header and the "Current Active Phase" pointer, which now points back to Phase 8 as the sole remaining active phase.
3. `PRD.md` §3/§4.2/§4.3/§6 updated: the cancellation window as a new business-rule row, CSV export and status filtering added to the admin Order Management feature row, Buy Again/tracking/reorder added to the retailer feature rows, and the §6 navigation diagram redrawn to show the real persistent-tab structure on both sides instead of the old admin hub-and-spoke.

---

## 📅 Session Log: 2026-08-15 → 2026-09-10 — Catch-up: undocumented commits + broadcast/bulk-import/wishlist/localization

_A run of commits landed on `feature/change-password-settings-tab` without a matching `agents.md` entry each time. Logged here in one pass rather than reconstructed retroactively per-commit, plus this session's own new work (all of it committed and pushed together at the user's request)._

### 📋 Previously uncommitted/undocumented work (commit history only, brief):

- **2026-08-15 — Change Password + Settings tab** (`7fd9c62`): Profile split into Profile/Settings tabs; Settings holds a Change Password action (Firebase Auth password-reset email), notification preferences, and log out.
- **2026-08-20 — README rewrite** (`306d23d`) and **Jyoti Kirana → Jyoti Traders rename** (`0f04bea`): project-wide rename across `firebase_options.dart`, `firebase_mode.dart`, `google-services.json`, test temp-dir prefixes, and doc references.
- **2026-08-29 — Logging refactor** (`9d70816`): dropped the never-wired Phase-1 Dio scaffolding (`api_client.dart`/`api_exceptions.dart`/`logging_interceptor.dart` + the `dio` dependency — the app talks to Firestore directly and always did); added a Crashlytics-backed `logWarning()` so release-build warnings surface instead of vanishing into `debugPrint`. Also an animated count-up on `AdminStatCard`.
- **2026-08-29 — Product-detail add-to-cart fix + QuantityPicker** (`0021f4c`): the add-to-cart confirmation used the app's single root `ScaffoldMessenger`, so it kept floating over whatever screen the retailer navigated to next. Replaced with `InlineToast`, scoped to the host screen's own widget tree. Also replaced the old chip+fixed-step quantity UI with `QuantityPicker` (presets + typed custom quantity + a doubling/halving stepper) for both weighed and unit-priced products; retired `WeightSelector`.
- **2026-08-29 — Order tracking stepper animation** (`12c6bc2`): completed steps pop/fill in sequence instead of appearing instantly, replaying live if the order advances while the screen is open.
- **2026-09-05 — Theme default + design snapshot** (`2f6fe67`): `ThemeModeController` now defaults to Light instead of System (matches the approved Zepto Violet mockup regardless of device theme); Figma design references and exported screen PNGs added to the repo.

### 📋 This session's work (2026-09-10, investigated in full and pushed):

- **Admin broadcast messaging** — send an announcement to all retailers (`BroadcastEntity`, `BroadcastRepository`/`BroadcastLocalDatasource`, `SendBroadcastScreen`, `BroadcastIngestionController` surfacing into the existing local `NotificationRepository`). Entry point: a button on `AdminDashboardScreen`.
- **Admin bulk product CSV import** (`bulk_product_import.dart` + `BulkImportProductsScreen`). Entry point: a button on `CatalogScreen`.
- **Retailer wishlist** (new `lib/features/wishlist/` module — controller + screen, `WishlistRepository`/`WishlistLocalDatasource`). Entry points: a heart icon on Product Detail and a link from Home; routed at `/wishlist`.
- **Saved delivery addresses** (`core/utils/saved_addresses.dart`) wired into Checkout and Profile; **product sort** (`core/utils/product_sort.dart`) wired into Search; **Buy Again** logic extracted into a standalone `features/orders/controllers/buy_again.dart` shared by Home and Order History/Detail.
- **Hindi + Marathi localization**: full `app_en`/`app_hi`/`app_mr.arb` (381 keys) + generated `AppLocalizations`, applied across the entire retailer flow (Home, Search, Cart, Checkout, UPI, Orders, Profile, Notifications, Wishlist, auth/onboarding) plus `AdminProfileScreen` and `SendBroadcastScreen`. **Left incomplete deliberately for now** (user said "let it be"): the rest of the admin panel — Dashboard, Catalog, Manage Products/Categories, All Orders, Order Management, Retailers (all 4 screens), Delivery Settings, Bulk Import — is still hardcoded English. Flagged as the one open gap if Hindi/Marathi-speaking staff (not just retailers) ever need the admin panel.
- `demo_activity_seeder.dart` added to seed a realistic retailer/order/notification dataset for demoing.
- **Verification before pushing**: `flutter analyze` — zero issues. `flutter test` — 331/331 passing. All new features confirmed wired end-to-end (routes registered, discoverable entry points, no dead/unreachable code, no leftover TODOs).
- Committed as two commits (`1ff86eb` new features, `871e026` localization + wiring) and pushed to `origin/feature/change-password-settings-tab` alongside this doc update.

### 💬 Latest Discussion Summary:

1. User asked "what is incomplete" before pushing — answered from a real audit (grepped every screen for `AppLocalizations` usage, checked every new feature's route/entry-point wiring, searched for TODO/ponytail markers) rather than assuming. Only real gap found: admin-panel localization, which the user explicitly chose to leave for later.
2. `phases.md`/`PRD.md` left untouched this round — none of this maps to an open phase-checklist item; it's the same "ad hoc feature work between phases" treatment as the 2026-07-29 through 2026-08-19 sessions.

---

## 📅 Session Log: 2026-09-10 (continued) — Backlog closed out: bug fixes + full "Suggested improvements" list

### 📋 Tasks completed:

Continuing autonomously from the user's own standing instruction ("verify the 3 bug fixes live, fix anything found, then implement the rest of the list without waiting for me") — verified on the Android emulator, found and fixed nothing new, then implemented every remaining backlog item.

**Bug fixes (verified live on `emulator-5554`, zero regressions found):**
- Cart/Checkout delivery-charge mismatch — new `resolveDeliveryCharge()` (`calculate_delivery_charge_usecase.dart`) is now the single source of truth Cart and Checkout both call, replacing Cart's hardcoded stub and Checkout's private duplicate.
- Admin catalog search/filter/sort — `AdminProductSort` + `filterAndSortAdminProducts()` (`core/utils/admin_product_filter.dart`), wired into `ManageProductsScreen`'s new search box/category dropdown/sort dropdown.
- Notification → order deep link — `notificationTargetRoute()` (`features/notifications/utils/notification_target.dart`), wired into `NotificationsScreen`'s tap handler.

**Retailer flow:** delivery ETA at checkout (`core/utils/delivery_eta.dart`, same-day/next-day/few-days bands off distance + a 3pm cutoff); category filter chips on Search; a coupon code field on Cart (`domain/value_objects/coupon.dart` — two demo codes, percent-off capped by `maxDiscount`/gated by `minOrderAmount` — `CouponController`, `OrderEntity.couponCode`/`discount`, `grandTotal` now nets the discount before adding delivery); `PressScale` tap-scale on `_PaymentMethodCard` (shimmer sweep needed no work — the `shimmer` package already animates).

**Admin flow:** three new `fl_chart` dashboard widgets (category-revenue donut, retailer-growth line, order-status funnel); bulk edit (stock/price-%) on Manage Products, paired with the existing bulk import, via a `_BulkEditDialogContent` `StatefulWidget` that owns its own controllers (an inline `showDialog` + manual dispose raced the dialog's closing animation and threw — fixed by giving the dialog its own `State`) and a `productSelectionModeProvider` so `AddProductFab` gets out of the bulk-action bar's way (a real hit-test collision, caught by a widget test, not a cosmetic one); full localization of the 14 remaining admin screens + 7 supporting widgets (~180 new `admin*` keys across all 3 arb files) — the deliberate gap the previous entry flagged and the user explicitly asked to close now.

**Cross-cutting:**
- First-run coachmarks for the wishlist icon (red dot badge), the Buy Again rail (dismissible tip bubble), and the floating cart bar (a one-time pulse on the "View Cart" pill, deliberately not a text bubble — both its hosts reserve exactly its own content height, and a taller bubble would reintroduce the overlap bug fixed on 2026-07-29). New `lib/shared/widgets/first_run_hint.dart` (`FirstRunHintsController`/`firstRunHintsProvider`/`FirstRunHint`), backed by a new `HiveKeys.seenFirstRunHints` set so each hint shows once per device, ever.
- Accessibility pass: `main.dart`'s `MaterialApp.router` now clamps `MediaQuery.textScaler` to `[1.0, 1.3]` via a `builder:` — this app's fixed-height rows/cards (product cards, summary rows, the floating cart bar) were never laid out against arbitrary system font scaling, so leaving it unclamped would overflow them; 1.3x still gives a real bump for low-vision users. Audited all 17 `IconButton` usages project-wide and added a `tooltip` (which Flutter also uses as the button's accessible/semantic label) to the 9 that had none: Home's logout icon, the notification bell, Cart's per-line delete icon, Profile's remove-saved-address icon, the auth screen's password-visibility toggle (dynamic show/hide), Product Detail's wishlist toggle (dynamic add/remove), Manage Products' clear-search icon, and Approval Queue's refresh icon.
- **Real test-infra gap found while adding the above**: `FloatingCartBar` becoming a `ConsumerWidget` (to read `firstRunHintsProvider`) and `NotificationBellButton` gaining a localized tooltip both meant their existing widget tests — and `home_screen_test.dart`, whose `HomeScreen` already read `firstRunHintsProvider` for the wishlist badge — needed a `ProviderScope`/`localStorageProvider` override or `localizationsDelegates` they didn't have; all were failing before the fix (confirmed by running them, not assumed) and are fixed now.
- Two runnable checks added per ponytail's rule for non-trivial logic: `test/unit/controllers/first_run_hints_controller_test.dart` (5 cases — load/dismiss/persist/no-op/keeps-siblings) and `test/widget/first_run_hint_test.dart` (3 — shows-when-unseen, bare-child-when-seen, dismiss-persists-and-hides), plus a new regression case in `floating_cart_bar_test.dart` asserting a first tap on the bar persists the dismissal.
- `dart format` run only on the files this session's accumulated work actually touched (88 files) — not the whole tree, same precedent as Phase 9.9 — which exposed 4 more instances of the same recurring `curly_braces_in_flow_control_structures` lint (a one-line `if` unwrapped by the formatter's line-break) documented back in Phase 6.4; fixed the same way.
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 380/380 passing.

### 💬 Latest Discussion Summary:

1. This entire session ran without further user input after the standing instruction quoted above — the user said they'd be away and would verify results themselves later. Nothing was committed or pushed (per standing project convention: only commit/push on explicit request), so all of this — plus the still-uncommitted work from the two 2026-09-10 entries above it — is sitting in the working tree awaiting the user's return.
2. `phases.md`/`PRD.md` left untouched — this whole backlog was ad hoc UX/bug-fix work requested directly by the user outside the phase checklist, same treatment as every other post-Phase-6 session.
3. The one still-open, pre-existing item from earlier in the project: confirming the 1 kg–2.4 kg slab rate (₹39 default) with the client — untouched by this session, unrelated to this backlog.

---

## 📅 Session Log: 2026-09-10 (continued) — Retailer Profile Screen visual revamp

### 📋 Tasks completed:

- **Retailer Profile Screen (`profile_screen.dart`) UI/UX Upgrade**: Implemented a comprehensive visual polish inspired by modern design references (Zepto/Blinkit/Skiper/GSAP-style cascade animations), strictly scoped to the retailer Profile screen without modifying shared widgets or admin screens.
  - **Bento-style Stat Strip Header (`_RetailerProfileHeader`)**: Replaced the previous flat gradient card with a deep `primaryDark` container featuring soft radial glows, glowing avatar with camera badge, and a 3-pill live stat strip (`_StatPill`) displaying:
    - **Orders**: Total orders placed (live from `orderHistoryProvider`).
    - **Business**: Total ₹ spent (calculated via `grandTotal.amount`).
    - **Since**: Retailer's membership joining date (`MMM yyyy`).
  - **Staggered Entrance Animation (`_AnimatedSection`)**: Implemented index-based cascade animations using `flutter_animate` (`80 + index * 70 ms` delay, 350ms fade-in + 320ms slide-up) for all profile section cards as the tab loads.
  - **Accent Section Headings (`_SectionLabel`)**: Elevated card headings out of cards into standalone bold labels (Inter w700, 16px) accented with a 3px vertical indicator bar (`primary` color).
  - **Morphing "Save Changes" Button (`_MorphSaveButton`)**: Replaced the default snackbar with an in-place morphing transition using `AnimatedSwitcher`. On successful profile save, the button animates into a green `success` button with a checkmark (`✓ Saved!`) with an elastic spring animation for ~1.8 seconds before smoothly reverting.
  - **Settings Tab Cascade**: Wrapped all 6 settings groups (Notifications, Appearance, Language, Change Password, etc.) in `_AnimatedSection` for smooth sequential entrance.
- **Verification**:
  - `flutter analyze` — zero issues found.
  - `flutter test` — 380/380 tests passing (including `profile_screen_test.dart`).
- **Release & Deployment**:
  - Built release APK (`app-arm64-v8a-release.apk` / `app-release.apk`).
  - Successfully installed directly onto connected physical device (Xiaomi `M2101K6I`, Android 13).

### 💬 Latest Discussion Summary:

1. User requested a walkthrough of what was implemented and how to see/test it on their phone.
2. Provided full visual breakdown and step-by-step verification instructions on-device.
3. User instructed to update `AGENTS.md` and push all changes to GitHub remote.

---

## 📅 Session Log: 2026-09-19 — Cart nudge, admin banners, PDF invoice, success animation

### 📋 Tasks completed:

- **Client checklist**: produced `Jyoti_Traders_Client_Checklist.docx/.pdf` (10 items the client must supply before launch — UPI ID, payment-confirmation decision, slab rate, warehouse/per-km rate, GST/Udyam/PAN, business name/address, logo, Play Store graphics, catalogue, support contact). Untracked in the project root.
- **Search screen**: added a back arrow (Search is a shell tab, so there was no route to pop) — closes the autofocus keyboard and returns to Home.
- **Cart nudge**: progress bar + a suggestion rail (regulars first, then closest-price) while under ₹2,500. Home's compact tile promoted to `shared/widgets/compact_product_tile.dart` and shared; fixed its weighed-product stepper (grams counted one at a time, no unit label).
- **Admin banners**: `config/banners` single document, dual-mode datasource, `ManageBannersScreen` + add/edit sheet (title, optional message, optional end date), dashboard button, `/admin/banners` route, carousel shows admin offers first. All strings in en/hi/mr.
- **PDF invoice**: new `pdf` package (**user-approved**, rules.md §11) + bundled Noto Sans / Noto Sans Devanagari in `assets/fonts/`. `ShareInvoiceButton` on the retailer's and admin's order screens; hidden for cancelled orders. **No GST split** (user's decision) — plain "Invoice"; seller GSTIN/address are empty `AppConstants` that print once set.
- **Success animation**: painted ring + tick + burst (`AnimatedSuccessCheck`), no Lottie file needed. Verified frame-by-frame by rendering to PNG; caught and fixed a stray dot at the tick's start.
- **Docs**: `rules.md` §1 and `ARCHITECTURE.md` package tables updated for `pdf`; `PRD.md` feature rows + new §4.6 Invoice; `phases.md` Post-Launch section.
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 418/418 passing (383 → 418). **Not run on a physical device** (none reachable).

### 💬 Latest Discussion Summary:

1. Two decisions asked up front because rules.md §11 requires it: the new `pdf` package (chose "`pdf` + bundled fonts") and GST handling (chose "simple invoice, no tax split").
2. Skipped Lottie deliberately — `lottie` is installed but unused; a painted animation needs no asset.
3. Nothing committed or pushed (standing rule).
4. **Open for the client**: whether prices include GST, per-product GST rate / HSN, seller GSTIN and registered address — needed before a compliant *tax* invoice.

### 🎨 Follow-up (same day): Saffron Dusk restored + real demo photos

- **Saffron Dusk theme back on the build.** The client's Saffron Dusk palette (primary \`#D9581F\`) had been replaced in the working tree by "Meridian" (indigo) on 2026-09-17; after comparing the two, the user chose saffron. Restored by reverse-applying the recorded Meridian edits (\`app_colors.dart\`, \`app_theme.dart\`, \`order_status_badge.dart\`, \`app_router.dart\` splash, \`auth_screen.dart\`, \`pending_approval_screen.dart\`, \`promo_banner_carousel.dart\`), so no other change was touched. Meridian's gradient tokens are gone. The profile header's glows were kept as theme-driven (they were hardcoded violet/teal before Meridian and now follow the palette). The invoice PDF colors now derive from \`AppColors.primary\` instead of a hardcoded violet.
- **Real demo photos.** \`demo_catalog_seeder.dart\` now gives all 16 demo products and 14 of 15 categories a real photo (Wikimedia Commons, free licences; **demo only** — replace with the client's own). Suavda stays on the placeholder (unclear what it is). Seed version 4: a phone already on version 3 has photos filled in place, never reseeded, so admin-added products survive. Covered by \`demo_catalog_seeder_test.dart\`. Needs internet on first view; a dead link falls back to the placeholder icon.

---

## 📅 Session Log: 2026-09-19 (continued) — Home search works in place; Search-tab icon bug

### 📋 Tasks completed:

- **Home search no longer redirects.** The Home bar was a fake tappable pill that `context.go`'d to the Search tab. It is now the real field, pinned above the content; typing swaps the home sections for results in place, clearing (✕) restores them. Android back on Home while searching clears the query instead of showing "Exit app?" (`_RetailerShell` in `app_router.dart`).
- **Search-tab icon bug, root cause**: the app theme's `InputDecorationTheme` sets `filled: true` plus `enabledBorder`/`focusedBorder` (12px box). Those override the `border: InputBorder.none` the pill passed, so a second filled box painted *inside* the pill and the icon sat outside it. Fixed structurally — new shared `SearchField` (`features/products/widgets/`) is one `TextField` carrying its own `prefixIcon`/clear button/pill borders, so the icon can't fall outside the box again.
- **One search, two entry points.** `SearchField` + `SearchResultsView` (moved out of the 503-line `search_screen.dart`) are shared by Home and the Search tab, both on `searchControllerProvider`; the field text re-syncs via `ref.listen` when the query changes from the other screen. Search tab is kept.
- **Tests**: 3 new in `home_screen_test.dart` (icon-inside-field under the real `AppTheme`, results-in-place + clear restores home, no-match state); `FakeProductRepository.searchProducts` now really filters. `flutter analyze` zero issues; `flutter test` 424/424.
- **Not verified on a device** (no `adb`/device reachable this session) — widget tests only.

---

## 📅 Session Log: 2026-09-19 (continued) — Settings overhaul, retailer UI polish, admin attention strip

### 📋 Tasks completed (each step verified with `flutter analyze` + tests before the next):

1. **Notification switches now work.** The three Settings switches were saved to the user record but read by nothing. New `notificationPreferencesProvider` (`notification_controller.dart`); stock alerts (`lowStockAlerts`, re-catches up when switched back on), broadcast ingestion (`promotions` — dropped for good while off) and pushed FCM messages carrying an `orderId` (`orderUpdates`) all check it.
2. **Shared Settings list** (`features/settings/`): `SettingsList` + `SettingsRow`/`SettingsGroup`/`showSettingsSheet`, used by both `ProfileScreen` (extra row: Notifications sheet → `NotificationPrefsBody`) and `AdminProfileScreen` (extra row: Delivery settings). Rows open small sheets (Appearance, Language, Text size, Support, About). Added: WhatsApp support (`AppConstants.kSupportWhatsAppUrl`), About with version (`package_info_plus`), Text size Auto/Small/Medium/Large (`TextSizeController` + pure `resolveTextScaler`, applied in `main.dart`), Clear image cache (`flutter_cache_manager`). Change-password and log-out dialogs are now defined once. Admin gained Language. Two new packages approved by the user; `rules.md`/`ARCHITECTURE.md` tables updated.
3. **Retailer UI**: haptics (steppers, ADD pill, sheet confirm); cart swipe-to-delete + Undo snackbar (via the tile's `_removing` flag so `Dismissible` leaves the tree the same frame); pinch-zoom product photo (`image_viewer.dart`); live order strip on Home (`activeOrderProvider`, localised per status); category rail on the category page (switches in place); fly-to-cart animation (`fly_to_cart.dart`, lands on the newest mounted `FloatingCartBar` via `CartFlightTarget`).
4. **Real bug found while building the rail, fixed at the root**: every `ProductCard` grid used a fixed 0.62 aspect ratio tuned at 1.0x text. Measured: an out-of-stock card needed ~270 dp vs ~255 (overflow, silently clipped in release) and any larger text size overflowed every card — which the new Text size option would have made easy to hit. One `productCardHeight()`/`productGridDelegate()` now sizes all four ProductCard layouts; out-of-stock became a badge over a dimmed photo (height-neutral). 36 widget tests fit-check 3 widths × 4 text scales × 3 states.
5. **Admin dashboard**: "Needs attention" strip (`attentionSummaryProvider` + `AttentionStrip`; chips only for non-zero counts, "all caught up" state, hidden until loaded) and week-over-week trend arrows on Today's Orders/Revenue (`trendPercent`, same-time-of-day window).
- **Deliberately skipped** (not in the request): privacy-policy link, delete-account (both still Play Store launch blockers), language-on-first-run.
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 506/506 passing. **No device reachable — none of this was seen running on a phone.**

### 💬 Latest Discussion Summary:

1. User asked for the whole suggested list "step by step"; asked two `rules.md` §11 approval questions (`package_info_plus`, `flutter_cache_manager`) — both approved.
2. Existing tests that drove the old inline Settings UI (7) were updated to the new tap-row-then-sheet flow, not deleted.
3. Nothing committed or pushed (standing rule). `PRD.md` unchanged — no business rule changed.

---

## 📅 Session Log: 2026-09-20 — Profile overhaul, admin Business details, Play Store account requirements

### 📋 Tasks completed (each step verified with `flutter analyze` + tests before the next):

1. **Pure logic first**: `computeProfileCompleteness` (photo / GPS address / GST / payout), `computeRetailerInsights` (month-to-date vs the same days last month, top products, favourite category), `trendPercent` moved to `core/utils/trend.dart`.
2. **Profile tab restructure**: `profile_screen.dart` 1,108 → 267 lines. Address, Business details and Payout each open their own sheet (`AddressSheet`, `BusinessDetailsSheet`, `PayoutSheet`) with a per-section Save and `EditSheetFrame`'s "Discard changes?" guard (drag-dismiss disabled — it would bypass the guard). Header extracted to `retailer_profile_header.dart`.
3. **New cards**: `ProfileCompletenessCard` (ring + tappable missing items), `ProfileQuickActions` (Orders / Wishlist / Addresses / Support), `ProfileInsightsCard`. Shared `TrendLabel` extracted from the admin stat card.
4. **Address polish**: `SavedAddressesSheet` with a default star + delete, Home/Shop/Warehouse label chips, two-letter initials avatar (`String.initials`).
5. **Admin Business details**: `BusinessProfileEntity` → `config/business` (dual-mode datasource + repository), `BusinessProfileSheet`, wired into `buildInvoicePdf` via a pure, tested `resolveSellerBlock` (blank fields fall back to the built-in constants; nothing invented). Logo not done.
6. **Play Store requirements**: retailer **Delete account** (`DeleteAccountDialog`, `AuthRepository.deleteAccount`, Firebase re-auth → doc → login) and a **Privacy policy** row that appears once `AppConstants.kPrivacyPolicyUrl` is set. `firestore.rules` lets a customer delete their own user doc.
- **Silent-failure gotcha (worth remembering)**: `auth_repository.dart`/`firebase_auth_repository.dart` use **CRLF** line endings, so my multi-line `perl -0pi` patterns silently matched nothing there (no error). Caught by analyze, redone with the edit tool. Check line endings (`file`) before scripting multi-line replacements.
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 551/551. **No device reachable — none of this was seen running on a phone.**

### 💬 Latest Discussion Summary:

1. User asked how to enhance the Profile screen, got a ranked list, then said "do all the things which u told" — everything listed was built except the admin logo.
2. **Open items for the client / before launch**: (a) supply a **privacy-policy URL** (also needed in Play Console) → set `AppConstants.kPrivacyPolicyUrl`; (b) enter the owner's **legal name, address and GSTIN** in Admin → Profile → Business Details; (c) **deploy `firestore.rules`** (customer self-delete); (d) Play Console's data-deletion form also wants a web link for deletion requests.
3. Nothing committed or pushed (standing rule).

---

## 📅 Session Log: 2026-09-21/22 — Dark/light theme root-cause fix, Notifications & Delivery Settings redesign, centered Settings pop-ups

### 📋 Tasks completed:

- **Theme bugs found from on-device screenshots (dark + light)** — five systemic causes, fixed once rather than per screen:
  1. `bodyMedium` (the style every un-coloured `Text` uses) was the *secondary* colour → now primary; muted text asks for `bodySmall`/`context.textSecondary`.
  2. `AppTheme` themed almost nothing → rebuilt as one `_build(brightness)` with button, divider, bottom-sheet, dialog, snackbar, FAB and full `ColorScheme` themes.
  3. New `core/theme/theme_colors.dart` (`context.textPrimary/textSecondary/surface/border/inset/cardDecoration()`); ~40 unguarded `AppColors.*Light` usages and 14 near-white `cardBorder` borders swept to it.
  4. `QtyStepper` filled with a near-white colour (white digits on white in dark) — fixed.
  5. Duplicated card chrome unified via `cardDecoration()`.
- **Regressions caught while verifying** (both from my own theme rewrite, both now covered by tests): `ColorScheme.copyWith(primary:)` leaves the *container* roles at Material's stock purple/teal (selected SegmentedButton segment rendered cyan) — pass everything to the constructor; FAB fell back to the soft tint — explicit `floatingActionButtonTheme`.
- **Sheets now open on the root navigator** so the floating cart bar / bottom nav can no longer sit over a sheet's Save button. Home's logout icon now asks for confirmation (`confirmLogout`, shared with Settings). Admin chart-card titles use the primary text colour.
- **Notifications redesign**: gradient hero (unread count, ringing bell, Mark all read), All/Unread filter, day grouping (Today / Yesterday / Earlier this week / Earlier via pure `groupNotificationsByDay`), colour-coded icon per `NotificationKind` (new field; older stored items fall back via `displayKind`), "View order" cue.
- **Delivery Settings redesign**: hero with live ₹/km readout and a truck animation, quick-rate chips, ± stepper, live "what retailers will pay" preview (2/5/10/25 km), warehouse card, pinned dirty-aware Save bar.
- **Settings pop-ups**: the small bottom sheets (Appearance, Language, Text size, Support, About, Notifications) are now big centred cards (`showSettingsPopup`) with option tiles (theme mini-previews, script badges, true-size "Aa" samples + live preview). **Smoothness pass**: no animated backdrop blur (recomputed full-screen every frame — the main cause of lag on the Redmi), card is one cached layer while it scales, contents animate only after it lands (`kPopupTransition`).
- New strings in en/hi/mr (`notifications*`, `adminDelivery*`, `settings*Subtitle`, `settingsDone`, …).
- **Gotchas worth remembering**: a `perl -pi` that reads arb entries with `:encoding(UTF-8)` but the file raw double-encodes the existing Hindi/Marathi (caught and repaired; use raw bytes both ways); `google_fonts` starts a font fetch when `AppTheme` is built, which the test runner blames on whichever test is running — tests build the theme via `test/helpers/theme_builder.dart` (guarded zone); a helper file named `*_test.dart` is run as a test.
- **Verification**: `flutter analyze` — zero issues. `flutter test` — 610/610 passing. Checked on an Android emulator and the client's Redmi (release build).
- Not done / open: category rail wraps "Firecrackers" mid-word; primary-button white-on-saffron is ~3.9:1 (brand colour, left as is); the other bottom sheets (address, business, payout, banner editor, quantity) are still sheets.

---

## 📅 Session Log: 2026-10-12 — Manual QA fixes (Pincode, Catalog FAB overlap, UPI payments chip)

### 📋 Tasks completed:

- **Pincode validation at Checkout**: Added strict 6-digit Indian PIN code validation so incomplete/invalid pincodes cannot pass order placement.
- **Catalog FAB overlap fix**: Fixed the "Add Product" floating action button overlapping the last row of short product lists on admin Catalog screen by ensuring scroll padding and bottom margins.
- **UPI payments chip scoping**: Filtered the admin dashboard's "UPI payments to confirm" shortcut chip so it routes directly to payment-status-scoped orders (`paymentStatus == paymentClaimed`) instead of dumping to the unfiltered All Orders tab.
- **Verification**: Committed as `0d797bb` after live verification on Android emulator.

---

## 📅 Session Log: 2026-10-13 — Edge-to-Edge Android 15+, Devanagari validation, accessibility & landscape responsiveness

### 📋 Tasks completed:

- **Edge-to-Edge display support for Android 15/16**:
  - Created shared `EdgeToEdgeOverlay` widget (`lib/shared/widgets/edge_to_edge_overlay.dart`) configuring `AnnotatedRegion<SystemUiOverlayStyle>` with transparent status and navigation bars and theme-aware icon brightness.
  - Applied `EdgeToEdgeOverlay` to full-bleed screens: `AuthScreen`, `OnboardingScreen`, `PendingApprovalScreen`, and `OrderSuccessScreen`.
- **Landscape & short viewport overflow resilience**:
  - Refactored `PendingApprovalScreen` to use `LayoutBuilder` + `SingleChildScrollView` + `ConstrainedBox(minHeight: constraints.maxHeight)` to eliminate layout overflow in landscape viewports (tested at 800×360).
  - Refactored `OrderSuccessScreen` with a centered `SingleChildScrollView` to prevent content clipping/overflow on short viewports (tested at 800×320).
- **Devanagari script support in validation**:
  - Updated `Validators.name` and `Validators.businessName` regular expressions to include the Devanagari Unicode block (`ऀ-ॿ`), allowing genuine Hindi and Marathi shop names and personal names (e.g., "रमेश काटकर", "साई कृपा ट्रेडर्स & कंपनी").
  - Added unit test cases in `test/unit/utils/validators_test.dart`.
- **Accessibility pass on Quantity Picker**:
  - Wrapped `_StepButton` in `QuantityPicker` with `Semantics` (`button: true`, `enabled`, localized `label`) and `Tooltip` with localized strings `quantityPickerDecrease` / `quantityPickerIncrease`.
  - Updated `app_en.arb`, `app_hi.arb`, and `app_mr.arb` localization files and regenerated localization classes.
- **Admin Dashboard Top Products error handling**:
  - Replaced raw string-interpolated error display (`Couldn't load top products: $e`) with `debugPrint` and a clean, localized error text `adminCouldntLoadTopProducts`.
- **Icon consistency**:
  - Swapped `Icons.ios_share_rounded` to Material `Icons.share_rounded` in `AllOrdersScreen` and updated widget test expectations.
- **Verification**:
  - `flutter analyze` — zero issues.
  - `flutter test` — 615/615 passing.

---

## 📅 Session Log: 2026-10-15 — Full manual test plan (A to Z, Light + Dark)

### 📋 Tasks completed:

- **`TEST_PLAN.md`** (repo root): setup, test accounts, demo data with expected slab prices / coupon / delivery-charge numbers, a Light/Dark visual checklist (V1–V12), **346 test cases** in 31 modules (127 P1 / 161 P2 / 58 P3) each with ☀ and 🌙 result columns, 10 cross-role end-to-end scenarios, a 55-screen theme sweep, bug template, exit criteria. Written from the actual routes, l10n strings, validators, seeder and constants — not from memory.
- **`Jyoti_Traders_Test_Cases.xlsx`** (repo root, generated from the .md): Summary sheet with live per-module/per-priority counts, Test Cases + Theme Sweep sheets with Pass/Fail/Blocked/N/A dropdowns and colours, Test Data, Known Issues, Bug Log.
- **10 known issues found while reading the code** (listed in §9 of the plan, not fixed — user asked for the plan first): sim login ignores password for self-signed-up accounts; rejected retailers see "pending" forever; Product Detail "Add" can push the cart past stock; cart "Clear all" has no confirm/undo; validator & coupon messages are English-only; orders never reduce stock (client question); bulk import only understands commas, so a paste from Excel/Sheets (tabs) likely fails; WELCOME10 is always exactly ₹250; launch placeholders (UPI ID, GSTIN, privacy URL); "Firecrackers" mid-word wrap.

### 💬 Latest Discussion Summary:

1. User asked for a structured A-to-Z test-case set covering light and dark mode. No app code changed. Nothing committed or pushed.

---

## 📅 Session Log: 2026-10-15 (continued) — Fixed 5 known issues + 1 checkout bug found on the emulator

### 📋 Tasks completed:

- **KI-02 Rejected retailer**: `PendingApprovalScreen` now checks `user.status == rejected` and shows a red "Application Not Approved" variant (block icon, own message and contact title, no "Browse Catalog"). New l10n keys in en/hi/mr.
- **KI-03 Cart past stock**: Product Detail's picker/Add only reach `maxQty − already in cart`; at the limit the button reads "All available stock is already in your cart". Buy Again capped the same way. Checkout re-checks live stock too (below).
- **KI-04 Clear all**: "Clear cart?" confirmation dialog before emptying.
- **KI-06 Stock never reduced** (default chosen, flagged for client in PRD §3): `ProductEntity.stock` is now a **double** (kg stock keeps decimals, 50 − 2.5 = 47.5; `stockLabel` for display; admin form/bulk import accept decimals for kg only). `PlaceOrderUseCase` takes `ProductRepository`, refuses lines above live stock (`InsufficientStockException`, localized at checkout) and takes stock after saving; `UpdateOrderStatusUseCase(order, status)` puts stock back on → Cancelled and takes it again on un-cancel. Shared `stock_adjustment.dart` (ponytail: read-modify-write, move to a Firestore transaction when Firebase is live).
- **KI-07 Bulk import from Excel/Sheets**: `decodeCsv(separator:)`; bulk import detects a tab-separated header.
- **New bug found on the emulator, fixed at the root**: Place Order saved the order but stayed on Checkout (`Bad state: Tried to use CheckoutController after dispose` in logcat). Cause: `cartRepositoryProvider`/`wishlistRepositoryProvider` watched the whole auth state, so Checkout's own profile save (and the FCM token refresh) rebuilt the cart → disposed the checkout controller mid-order. Now they `select` only the uid. Also added a `_placing` guard — the button's spinner only started after the profile save, leaving a double-tap window for two orders. Regression test `cart_repository_scope_test.dart`.
- **Tests**: 16 test helpers moved to `double stock`; new cases for stock take/return/refusal, weighed kilos, cancel/un-cancel, TSV import, decimal stock rules, uid-scoped cart. `flutter analyze` 0 issues, `flutter test` **625/625**.
- **Emulator verification** (Medium Phone API 36.1, debug APK): rejected screen (light + dark), PDP stock cap, Clear-all dialog (cancel + confirm, light + dark), order of all 4 Toor Dal → "Out of stock", cancel → back to 4, new order → Order Success screen, admin catalog "Stock: 2" and Turmeric "Stock: 47.5". **Not verified on device**: tab-separated paste (adb can't type a tab into a Flutter field — covered by unit test).
- **Gotchas**: on this emulator adb `input text` into plain-text Flutter fields only works with Gboard disabled (`adb shell ime disable …LatinIME`, re-enable after); fast injected text into search/name fields keeps only the first character.

### 💬 Latest Discussion Summary:

1. **KI-11 fixed at the user's request (same day)**: per-kg rates were shown rounded to whole rupees ("2.5 kg @ ₹200/kg" while ₹199.50/kg was charged; rate card ₹205 for ₹204.75). New `formatRate()` in `currency_formatter.dart` (reuses `formatRupees`, minus the ₹ the l10n strings already carry) replaces all 11 `toStringAsFixed(0)` rate displays — rate card, product card, compact tile, search result, quantity sheet (×3), product page, cart line, order line, admin product tile. Found while checking it on the emulator: `formatRupees` showed float dust as fake paise (210 × 1.10 = 231.00000000000003 → "₹231.00"); now it rounds to paise before deciding whole vs. fractional, which fixes it for every money display. Tests added in `currency_formatter_test.dart`. `flutter test` **628/628**, analyze clean; emulator shows ₹231 · ₹210 · ₹204.75 · ₹199.50/kg and "2.5 kg @ ₹199.50/kg — ₹498.75" in cart and order detail (dark mode).
2. `TEST_PLAN.md`/xlsx updated (PEND-10, PDP-12, CART-09/22, ORD-18…21, BULK-06/07, APRD-05b, KI table — KI-11 now fixed). `PRD.md` §3 gained the Stock rule.
3. **User asked again to fix the checkout bug** (quoting the summary) — it was already fixed; re-verified on the emulator, adding the untested piece: a fast **double tap** on Place Order (two taps in one adb call) → exactly one order (#84CD3FB5) and straight to Order Success. While re-checking, the device log showed `Tried to use RetailerOrderController after dispose` from an earlier cancel: Order Detail only `ref.read` its autoDispose cancel controller, so Riverpod disposed it mid-call (the "Order cancelled." snackbar was swallowed in debug). Fixed by watching it in `build()` and using its `isLoading` for the button (dropped the local `_isCancelling`); re-verified on the emulator — cancelled, snackbar shown, no errors in the log. Same read-only pattern remains in admin product/category list actions → logged as **KI-13** (harmless in release).
4. **Docs/context files updated at the user's request**: `phases.md` (progress table fixed — Phase 8 was shown "Not Started 0/8" though 6/13 were done, Phase 9 row was missing; new Post-Launch entries for 2026-10-12/13 and today; stale "Next Immediate Task" replaced), `PRD.md` (rejected-retailer screen, decimal kg stock, exact rates), `ARCHITECTURE.md` (stock_adjustment.dart, edge_to_edge_overlay.dart, order flow stock steps, `products.stock: number`), `rules.md` (§5: watch autoDispose controllers you await, select only the uid for user-scoped providers; §10: never oversell stock, money shown exactly as charged), `README.md` (stock rule, test-plan pointer, stale "56 test files" → 97), `DEVLOG.md` (stock-timing decision). `New folder/code/AGENTS.md` is an unrelated Figma Make scaffold — left alone. `flutter test` 628/628, analyze clean. Then committed and pushed at the user's request.

---

## 📅 Session Log: 2026-11-07 — Full-app bug sweep

### 📋 Tasks completed:

- **Automated checks first**: `flutter analyze` clean, `flutter test` 628/628 before any change. Then read the money/stock/auth/data paths by hand (pricing, cart, checkout, order placement, stock, Firestore models + rules, auth, router, admin controllers).
- **Fixed (9)**:
  1. **Stock writes blocked in live Firebase** — `firestore.rules` let only admins write `/products`, but placing/cancelling an order writes stock from the retailer's phone. An approved retailer may now change only `stock`/`updatedAt` (`ponytail:` any value — move to a Cloud Function/transaction later).
  2. **Duplicate-order risk** — if that stock write failed *after* the order was saved, checkout reported failure, kept the cart, and a retry placed the order twice. New `adjustStockBestEffort()` (`stock_adjustment.dart`), used by `PlaceOrderUseCase` and `UpdateOrderStatusUseCase`.
  3. **Bulk-imported kg products without rate columns** had no rate card; their order lines then read as grams (3 kg shown on the order/invoice/share text as "3 g", stock reduced by 0.003 kg). Blank rate columns now default to the row's price, so every kg product is sold by weight like the Add/Edit form already enforces.
  4. **Coupon discount missing** from Order Detail (retailer + admin) and the share text — Subtotal + Delivery didn't equal Total. Added the line; CSV export gained a Discount column and prints amounts to 2 decimals (no float dust).
  5. Checkout recorded a coupon code on orders where it gave ₹0 (cart below the coupon's minimum).
  6. **KI-13 fixed** — Manage Products, Manage Categories and Bulk Import now watch their auto-disposing controller. Bulk import was the real casualty: in debug, a save slower than one frame disposed the controller and the import stopped after the first product. New multi-row test proves it (red without the fix).
  7. Router: a signed-in retailer was only redirected away from `/admin` exactly; now from every `/admin/...` route.
  8. Email validator rejected real domains with 5+ letter endings (`.store`, `.online`).
  9. Added `firestore.indexes.json` (orders: `userId` + `createdAt desc`) and wired it in `firebase.json` — the retailer's Orders query fails without it on live Firestore.
- **Verification**: `flutter analyze` zero issues; `flutter test` **634/634** (6 new). Not run on a device this session.

### 💬 Open — needs the live Firebase project (not changed blind):

1. **Profile edits don't reach the app in Firebase mode** — the auth stream only fires on sign-in/out, so saved address/GST/payout/notification switches show the old values until restart (simulation mode is fine). Fix: drive auth state from the user doc's `snapshots()`; also removes the sign-up race where the first auth event can find no profile doc yet.
2. **Admin broadcasts are device-local Hive** — they never reach other phones. Needs a Firestore `broadcasts` collection + rule.
3. Coupon `discount` on an order isn't validated by `firestore.rules`.

## 📅 Session Log: 2026-11-07 (continued) — UI bug hunt (paused mid-way)

### 📋 Done (all uncommitted; nothing pushed):

- **Method**: a temporary overflow sweep (`tool/ui_sweep/ui_sweep_test.dart.txt` — rename to `test/zz_ui_sweep_test.dart` to use, delete after). It boots the real app per role (retailer/admin/pending/rejected/guest/onboarding) x language (en/hi/mr), visits ~60 routes, opens every Settings/Profile pop-up and one quantity sheet, and logs every RenderFlex overflow/exception. Needs a merged Noto Sans + Devanagari font so text measures realistically: build `SweepFont-Regular.ttf`/`-Bold.ttf` with `fontTools.merge.Merger` from `assets/fonts/NotoSans-*.ttf` + `NotoSansDevanagari-*.ttf` (set `PYTHONIOENCODING=utf-8` on Windows). Run: `flutter test test/zz_ui_sweep_test.dart --dart-define=SWEEP_FONT_DIR=<dir> --dart-define=SWEEP_OUT=<file> [--dart-define=SWEEP_W=360|320] [--dart-define=SWEEP_SCALE=1.0|1.3] [--dart-define=SWEEP_STRESS=true]` (STRESS = long shop/product/category names). The run hangs at teardown if Hive is closed between tests; the file reuses boxes instead.
- **UI bugs found + fixed**:
  1. Category cards overflowed on Home / category page / side rail (fixed-ratio grid, fixed 112 rail rows) -> `CategoryCard.heightFor(context)` drives the Home grid (`mainAxisExtent`) and the rail (`_railItemExtent`); rail scroll controller now built in `didChangeDependencies`.
  2. "Buy again"/"You may also like" rails overflowed at large text (fixed 196) -> `CompactProductTile.railHeight(context)`.
  3. Promo banner overflowed at large text (fixed 92) -> scales with text size.
  4. Admin dashboard "Retailer approval queue" header overflowed (Hindi/Marathi, narrow) -> `Expanded` + ellipsis. Admin order card header (order number vs status badge) overflowed -> `Flexible`.
  5. `/admin/approval-queue/:uid` crashed with a null cast when opened without the in-memory retailer -> router `redirect` to the queue.
  6. Appearance pop-up preview overflowed 22px on 320dp phones -> `FittedBox(scaleDown)` in `_MiniScreen`.
- **Sweep status**: 360dp @1.0x text = clean. 360dp @1.3x had only a 0.3px category-card overflow (bumped the label line-height factor 1.45 -> 1.5, **not re-run**). 320dp @1.0x had only the Appearance pop-up (fixed, **not re-run**). Not yet run: 320dp @1.3x, `SWEEP_STRESS=true`, and the **dark-theme** pass.
- **Not yet verified after the last two edits**: `flutter analyze` + `flutter test` (last full run 634/634 was before the UI edits; analyze was clean after the first batch). Debug APK is built (`build/app/outputs/flutter-apk/app-debug.apk`) and an Android emulator (`emulator-5554`, adb at `%LOCALAPPDATA%/Android/Sdk/platform-tools/adb.exe`) was booted but nothing was looked at on it yet.
- Static checks done: no light-only colors without a dark check (only the two intended gradients); all IconButtons have tooltips.

### 💬 Next steps when resuming:
1. `flutter analyze` + `flutter test`; fix anything the layout edits broke (existing tests may pin old sizes).
2. Re-run the sweep: 360/320 x 1.0/1.3, then `SWEEP_STRESS=true`; add a dark-theme pass (sweep is light only).
3. Install the debug APK on the emulator and eyeball Home, a category page, Cart, Checkout, Profile pop-ups in light + dark.
4. Delete `tool/ui_sweep/` (or keep it as a dev tool), then commit (nothing from 2026-10-13 onward is committed - see the earlier note).

## 📅 Session Log: 2026-11-18 — Live Firebase project, demo seed, end-to-end order, live-mode fixes

### 📋 Tasks completed:

- **Live Firebase project `jyoti-traders-app`** (Spark plan, Firestore in asia-south1, Email/Password auth, Analytics linked). Real Android config in `google-services.json`/`firebase_options.dart` (web/iOS still placeholders). First admin created by hand in the console (`users/{uid}` with `role: admin`). `firestore.rules` published from the console (CLI login never completed); orders index `userId ASC, createdAt DESC` created. **Storage not enabled** — needs the Blaze plan; user deferred it, so photo/payment-screenshot uploads fail until then.
- **Demo catalog seeded into live Firestore** (15 categories, 31 products) via a temporary admin button, removed again the same session.
- **End-to-end order verified on the emulator against live Firebase**: retailer sign-up → order (2 × Basmati, ₹4,600 COD) → retailer Orders tab (index works) → admin All Orders → status Confirmed; stock 40 → 38. Test retailer `niranjanpatil1683+retailer@gmail.com`, order `#B0798C1C` remain in the live DB.
- **Fixes found while doing it:**
  1. Email validator rejected `+` (plus-addressing) — fixed + test.
  2. Admin's Approved-retailers list / retailer count was a one-shot fetch made at login, so an approval never showed until pull-to-refresh → now a live stream (`watchApprovedUsers`). The "retailer approved itself" scare was this: rules make self-approval impossible; the approval came from the admin account.
  3. **Live mode only:** the signed-in user was read once at sign-in, so profile saves (address, GST, payout, switches) and an admin's approval needed an app restart → `authStateChanges` now follows the user doc's `snapshots()`. Knock-ons fixed with it: FCM token save keyed on uid (it would otherwise loop: save → doc change → save), order history keyed on uid, broadcast ingestion keyed on uid and serialised (overlapping runs duplicated broadcasts).
  4. Admin broadcasts were device-local Hive → now a Firestore `broadcasts` collection (simulation mode keeps Hive) + rule (signed-in read, admin write), republished.
- **Verification**: `flutter analyze` clean; `flutter test` 636/636 (new: live auth-stream test with mocktail Firestore mocks, approved-stream regression, broadcast burst-dedupe regression — the last one confirmed red against the old code). On the emulator: profile name change shows instantly; broadcast lands in Firestore.
- **Gotchas**: Gboard must be disabled for `adb input text` (re-enable after); disabling it shows a voice panel that pushes bottom sheets up — re-screenshot before tapping. Console rules URL is `/firestore/databases/-default-/security/rules`; paste rules via `Get-Content -Encoding UTF8 | Set-Clipboard` or ₹/— get garbled.

### 💬 Open:
1. Blaze + Storage (photos, UPI screenshots); `storage.rules` still unpublished.
2. Coupon `discount` not validated by `firestore.rules`.
3. Delete the test retailer/order/broadcast before launch; admin display name was changed to "Owner Admin" during testing.
4. Client items unchanged: UPI ID, GSTIN/legal address, privacy-policy URL, Play Store graphics, real catalogue.

---

## 📅 Session Log: 2026-11-19 — Repo cleanup, photos moved to Cloudinary (no Blaze needed)

### 📋 Tasks completed:

- **Repo cleanup** (`1b8050c`): removed what the Flutter app never used — the Vite/React scaffold from the Figma Make export (`src/`, `index.html`, `package.json`, `pnpm-lock.yaml`, `tsconfig.json`, `vite.config.ts`, `.mise.toml`), Figma reference folders (`New folder/`, `figma_reference/`, `.figma/`), `28 july.md`, `test_output.txt`, plus untracked junk (`build/`, `.dart_tool/`, `bash.exe.stackdump`, empty `cmdline-temp-test/`). Grepped `lib/`, `test/`, pubspec and Android/Firebase config first — nothing referenced them. Tracked files are recoverable from git history. **Kept**: screenshots/PDFs, client checklist, test cases, `temp_hive/` (`test/widget_test.dart` opens it), `tool/ui_sweep/`, the keystore.
- **Verified after cleanup**: debug build installed and ran on the emulator (Firebase mode — permission prompt, onboarding, login validation, Sign Up all render; no app errors in logcat). `flutter analyze` clean, `flutter test` 636/636. A first full test run silently died at test 380 (output stopped, no process left); the file passed alone and a rerun passed in full — environment, not code.
- **Photos now go to Cloudinary** (`45c3e87`) — the project is still on Spark, and Firebase Storage needs Blaze (Google asks a ₹1,000 prepayment in India, which the user didn't want). `ImageUploadService` now picks: Cloudinary when `AppConstants.kCloudinaryCloudName`/`kCloudinaryUploadPreset` are set → Firebase Storage on a live project → local path (simulation). The four upload methods (product image, category icon, payment screenshot, profile photo) collapsed onto one private `_upload`. Upload is a hand-rolled multipart POST on `dart:io` — **no new package**. Account: cloud name `docslwg97`, unsigned preset `Jyoti Traders` (both public by design; the API secret is not in the app and never should be). Unsigned presets can't overwrite or delete, so an edited photo uploads as a new image and `delete*` are no-ops on Cloudinary.
- **Tests**: `test/unit/services/image_upload_service_test.dart` (3) against a local fake `HttpServer` — correct URL/preset/folder and `secure_url` returned; a non-200 throws instead of saving a broken URL; blank settings keep the old fallback. Full suite 639/639, analyze clean.
- **Real-world checks**: a throwaway test pushed a 108 KB PNG through the real service to real Cloudinary; the returned link served it back (HTTP 200, same byte count). Then the user uploaded an admin profile photo from their phone (release APK, 26.3 MB arm64, installed on the Redmi `M2101K6I`) and confirmed it in the Cloudinary Media Library under `profile_photos`.
- **Payment screenshots stay on Cloudinary** (`2245131`, comment only): the link is the only lock, but it's a random id, Cloudinary folder listing returns 401 (tested), and the URL lives only in the order doc, which `firestore.rules` lets just the owner and admin read. Remaining risk is a forwarded link. Firestore-stored images were rejected (more code, slower order lists). Move to Firebase Storage if the shop goes on Blaze anyway.

### 💬 Latest Discussion Summary:

1. The user believed the ₹2,500 Play Developer account covered "everything needed" for the Play Store. Clarified: that fee only lets you publish; Firebase Storage is a separate Google Cloud billing (Blaze) decision.
2. **Gotchas**: Cloudinary rejects `data:` URIs on this account ("Unsupported source URL") — test with a real file (`-F file=@x.png`). A wrong cloud name and a missing preset give different errors, so a deliberately fake preset checks the cloud name. The Claude-in-Chrome extension wasn't connected; the user's Brave browser isn't reachable.
3. **Open**: two throwaway test images in Cloudinary (`connection_test/`, one dashboard PNG in `product_images/`) — harmless, deletable only from the dashboard. The admin Add Product → photo → retailer grid flow wasn't clicked through by Claude (no admin login), but the upload path it uses is proven above. Previous open items unchanged (test retailer/order in live Firebase, client launch items).
4. **Firestore rules hardened** (closes the old "coupon `discount` not validated" item): order create now requires a real coupon with its own minimum/percent/cap (WELCOME10, FLAT5 — mirrored from `kDemoCoupons`, `test/unit/firestore_rules_coupons_test.dart` fails if they drift), and `grandTotal == subtotal − discount + delivery` with delivery ≥ 0. A retailer's stock write must be a number ≥ 0. Proven in the Firestore emulator: `tool/rules_test/` (`npm install` once, then `npm test`; Java + Firebase CLI needed, no login) — 15/15 pass on the new rules, and 9 of them fail against the old rules (`RULES_FILE=<path> npm test`). **Ceiling, still open**: item prices/subtotal come from the retailer's phone and stock can still be zeroed or inflated by a tampered app — closing those needs server-side code (Cloud Functions → Blaze); admin order review is the backstop. **Must be republished in the Firebase console** (Firestore → Rules) to take effect.
5. **Rules published by the user, then checked against live Firebase on two emulators** (admin on Medium Phone, a new retailer on Pixel 9a using an x86_64 release APK, since the 199 MB debug APK doesn't fit on either emulator). Flow tested: sign-up → admin approval → order without coupon (#55F9EBFC, ₹4,600) → order with WELCOME10 (#8E5295F8, ₹250 off, ₹4,350) → retailer cancel. All accepted. Basmati stock went 38 → 36 and stayed at 36 after the second order and its cancel, so both stock writes passed. **More test data to delete before launch**: retailer "Rules Test Store" (`…+rulestest@gmail.com`) and those two orders. **Gotcha**: a long-running emulator can lose DNS ("Unable to resolve host firestore.googleapis.com"; the app looks frozen or hits an ANR). Rebooting Android doesn't fix it: kill the emulator process and cold-boot (`-no-snapshot-load`).

---

## 📅 Session Log: 2026-11-20/21 — P1 manual test pass (live Firebase) + bug fixes

### 📋 Tasks completed:

- **Manual P1 pass** from `TEST_PLAN.md` on two emulators against live Firebase (admin: Medium Phone API 36.1, retailer: Pixel 9a; x86_64 release APK re-signed with the debug key). About 105 of the 135 P1 cases run; everything core passed (auth/approval, cart, slab prices, coupons, COD + UPI checkout with Cloudinary screenshot, order lifecycle both sides, stock down/up, profile, theme, language, invoice PDF, admin CRUD). Client details (UPI ID, GSTIN, privacy URL) skipped at the user's request.
- **Bugs found and fixed**:
  1. **targetSdk 34 → 36** (`android/app/build.gradle.kts`) — Play requires 36 for new apps. The app now draws behind the status bar (Android 15+), so `AppBarTheme.systemOverlayStyle` makes the bar transparent with icons matching the theme. Checked on Android 16: no more black band, icons readable in light and dark.
  2. **Login/sign-up errors showed raw Firebase text** (`[firebase_auth/invalid-credential] …`). `AuthError` now carries the Firebase code; `auth_screen.dart` maps it to translated messages (wrong credentials, email in use, weak password, too many tries, no internet, disabled, generic). New keys `authError*` in en/hi/mr. Seen live: "Incorrect email or password.", "No internet connection…".
  3. **Cancelled orders counted as spend** in the retailer profile header and the admin Retailers list. Both now skip cancelled orders (order count still includes them).
  4. **Dashboard chips opened unfiltered tabs**: "Orders unconfirmed 30+ min" now pushes All Orders on the Pending filter (`initialFilter`), "Low stock" pushes Manage Products sorted lowest stock first (`initialSort`).
  5. **Notifications were shared by every account on one phone** (and a broadcast showed twice after switching account). The Hive inbox is now keyed by uid like the cart; the FCM initializer reads the inbox at message time so it doesn't re-run on sign-in. Old shared-key notifications are no longer shown (device-local history only).
  6. **New category landed before the last one** — order was `count`, but seeded orders start at 1. Now max order + 1.
  7. **"Use current location" could spin forever** with no GPS fix: 20 s limit then last known position; reverse geocode times out after 15 s. Not reproduced on device after the fix (covered by the existing null-handling paths).
- **Not bugs after all**: the "missing" bulk-imported soap row was the emulator losing DNS mid-import (the write sat queued in Firestore's local cache; re-tested, it imports fine). COD orders *do* have "Mark as Paid" — it's below the fold on Order Management.
- **Tests**: new `auth_controller_error_test.dart`, notification per-account isolation (simulation test), cancelled-order spend (retailers list test), category order now asserts "after the highest order", attention-chip tests rewritten for the new targets. `flutter analyze` clean, `flutter test` **642/642**.

### 💬 Open:
1. Rest of the P1 list not run: BULK-06 (tab paste), DLV-03/05/06 + E2E-07 (rate change), APROF-03 (business details on invoice), SYS-07/08/10, most of the dark-mode visual pass.
2. **More test data in live Firebase to delete before launch**: order #0EEA380D and #961A4CFF (Rules Test Store), product "hsjsns", "QA Bulk Rice 5kg", "QA Bulk Soap2", "QA Test Masala", "QA Test Category", banner "QA Test Offer", plus the items listed on 2026-11-19.
3. Nothing committed or pushed.

---

## 📅 Session Log: 2026-11-23 — UI overflow sweep finished, P1 device checks on Pixel_9a

### 📋 Tasks completed:

- **UI overflow sweep (tool/ui_sweep)**: 320dp @ 1.3x text found 13 overflows in 5 files, all fixed — notification hero pills (`Flexible` + ellipsis), Add/Edit Product category and unit dropdowns (`isExpanded`), `PrimaryButton` label, auth sign-in/sign-up toggle (`Row` -> `Wrap`). Re-run clean at 320/1.3x and the long-name stress at 360/1.0x and 320/1.3x. Dark theme not swept (overflow is theme-independent). `flutter analyze` 0 issues, `flutter test` 642/642.
- **Live-Firebase device checks on Pixel_9a** (x86_64 release APK; uninstalled the old build first, version-code downgrade): DLV-05 rate save (Rs10 -> Rs15, preview x1.5), SYS-07 rate persists after force-stop, SYS-08 orders/statuses/session persist, DLV-06/E2E-07 checkout charge = 2.956 km x Rs15 = Rs44.34 (matches Haversine to the default warehouse), full retailer dark-mode pass (Home, Search, Orders, Cart, Checkout, Notifications, Profile, Settings) clean.
- Created test retailer **QA Store** (`niranjanpatil1683+qa23nov@gmail.com`) and had it approved by the admin; the admin and retailer passwords were typed by the user / not stored here.
- **Not run on device**: DLV-03 validation, APROF-03 invoice business details (would write fake legal data to live), BULK-06 tab paste, SYS-10, admin dark mode.

### 💬 Open:
1. Delivery rate in live Firebase was set back to Rs10/km (the default) after the Rs15 test and verified on Pixel_9a. Rs10 and the warehouse location (default 21.1458, 79.0882) are still placeholders — set the client's real rate and warehouse once given.
2. More test data to delete before launch: retailer QA Store (+ its cart), plus everything listed on 2026-11-20/21.
3. Orders tab shows a red dot with zero orders (probably a first-run hint, unconfirmed); delivery rate box shows `15` after a chip tap but `15.0` on reopen (cosmetic).
4. Gotcha: with Gboard disabled for `adb input text`, Flutter's first BACK after typing opens an IME picker that swallows the next text — dismiss it and retype; two BACKs at a tab root exit the app.

---

## 📅 Session Log: 2026-11-23 (continued) — App renamed to "Jyoti Kirana Store"

- Client wants the app called **Jyoti Kirana Store** (reverses the 2026-08-20 rename to Jyoti Traders for display purposes). Renamed everywhere user-visible: Android label, iOS/web names, `kAppName`, splash/login/pending screens, the three ARB files + generated localizations, invoice/share text, seeded demo data and defaults, the UPI payee placeholder, the dashboard title ("Jyoti Kirana Store Admin"), docs (README, PRD, ARCHITECTURE, rules, TEST_PLAN, phases) and the sweep tool.
- **Deliberately unchanged**: package/application id (`com.traders.retailer.traders_retailer` — permanent after first upload, invisible to users), the Cloudinary upload preset name (`'Jyoti Traders'` — it must match the preset in the Cloudinary dashboard), the Firebase project id, the `JyotiTradersApp` class name, repo/folder names, keystore file name, and earlier history entries in this file.
- Play Console: use **Jyoti Kirana Store** as the developer name and Store title. `flutter analyze` clean; `flutter test` all passing after updating one test.

---

## 📅 Session Log: 2026-11-26 — Play developer account created, privacy policy written, first .aab build

### 📋 Tasks completed:

- **Google Play developer account created** (personal, developer name **Jyoti Kirana Store**). Trader status declared as **Trader** (the app serves a business; contact details are shown only to EU users). Identity documents uploaded — Google is reviewing (a few days, email on completion). Android-device verification done. **Phone verification still open**; it unlocks after identity approval. Website = "I don't have a website" for now.
- **Privacy policy** written at `hosting/privacy-policy.html`, from what the code actually collects: sign-up details, addresses + GPS only on tap, GST, bank/UPI payout details, gallery-only images (profile photo, payment screenshot → Cloudinary), orders, FCM token, Analytics events, Crashlytics, App Check. States that orders/invoices are kept up to 8 years (tax records), since `deleteAccount` removes only the login and the `users/{uid}` doc. The `#delete-account` section doubles as Play's required **account-deletion web link** (in-app path Profile → Settings → Delete account, or by email). Mobile-friendly, light/dark.
- `firebase.json` gained `"hosting": { "public": "hosting", "cleanUrls": true }` → free Firebase Hosting on Spark, URL will be **https://jyoti-traders-app.web.app/privacy-policy**.
- Started `flutter build appbundle --release` (version 1.0.0+1, signed with the upload key from `android/key.properties`). Output: `build/app/outputs/bundle/release/app-release.aab`.

### 💬 Next steps when resuming:

1. User runs `! firebase login` (Firebase CLI 15.36 is installed, no account authorised yet), then `firebase deploy --only hosting` and open the URL to check it.
2. Set `AppConstants.kPrivacyPolicyUrl` to that URL (makes the in-app Privacy policy row appear), `flutter analyze` + `flutter test`, rebuild the `.aab`.
3. While Google verifies identity: collect ~12 testers' Gmail addresses for the 14-day closed test, store graphics (512×512 icon, 1024×500 feature graphic, ≥2 screenshots; client still owes the logo).
4. Privacy page, `firebase.json` hosting block and the `phases.md` Phase 8 refresh committed (`0a4a6b5`) on 2026-11-26. Not pushed.

---

## 📈 Future Action Items & Checklist

- [x] Receive details from the client (Name, Logo, Business model, Payments, Play Store details).
- [x] Set up Firebase Project / backend config.
- [x] Implement onboarding & authentication flows (with role-based routing and manual admin approval status check).
- [x] Enforce business rules in code (Minimum order of ₹2,500, delivery charge calculation per km, quantity-based slab pricing for per-kg products — `PRD.md` §4.5).
- [x] Confirm the 1 kg – 2.4 kg slab rate with the client (₹39 confirmed).
- [x] Implement initial theme & design system screens (Home, Category, Detail).
- [ ] Confirm the stock rule with the client — stock taken when an order is placed, returned on cancel (`PRD.md` §3, `DEVLOG.md` 2026-10-15).
- [ ] Run the full manual QA pass in `TEST_PLAN.md` (Light + Dark) on the client's phone before the Play Store build.
- [x] Fix KI-13 (admin product/category list actions should watch their autoDispose controller).

---

## 🛠️ Code Quality & Engineering Rules (15+ Years Experience)

_Every code snippet generated during this project must adhere to these guidelines:_

1. **Clean Architecture & SOLID**: Clean separation between UI (Presentation), Controllers/Notifiers (State), and Data (API/Cache/Models).
2. **Modern State Management**: Use Riverpod with auto-dispose, keeping logic decoupled from the widgets.
3. **High-Performance UI**:
   - Maximize `const` widget caching.
   - Use `ListView.builder` with `itemExtent` for long lists.
   - Use `CachedNetworkImage` with clean shimmers.
4. **Resilient Networking**: Dio HTTP client with interceptors for error handling, JWT refresh, and retry logic.
5. **Type Safety**: Safe serialization/deserialization with null-safe mappings and default fallbacks.
6. **Strict Business Rule Validation**:
   - Always validate minimum checkout amount is ₹2,500.
   - Require account verification/manual approval check on onboarding/login.
   - Show contact support with phone `9860460325` / email `vishvatejkatkar007@gmail.com` if account is pending approval.
   - Support two user roles: Admin (owner) and Normal User. On login, dynamically route Admin to the Admin dashboard (to manage products, categories, and view orders) and Normal Users to the consumer marketplace.

---

## 📅 Session Log: 2026-11-26 — Demo APK with fuller built-in data

- `isFirebasePlaceholder` now returns true when built with `--dart-define=DEMO_MODE=true`, so a build with real Firebase credentials can still run fully offline on the Hive demo data (live Firebase untouched).
- Demo catalog v6: 47 more products (3 per category, prod_32–prod_78; total 78 across 15 categories), photos fall back to the category icon; upgrade path now appends any missing demo product by id. Activity seed v3: 5 more notifications.
- `flutter analyze` clean, `flutter test` 642/642. Built `flutter build apk --release --target-platform android-arm64 --dart-define=DEMO_MODE=true` → `build/app/outputs/flutter-apk/JyotiKiranaStore-DEMO.apk` (26.3 MB), installed on the Redmi `M2101K6I`; it replaced the live build there (same package id). Demo logins: admin@jyoti.com / admin123, retailer@jyoti.com / retailer123.
- **Never upload a DEMO_MODE build to Play** — the Play `.aab` must be built without that define.
- **Theme "System" bug fixed (same day)**: picking System cleared the saved value, which loaded back as Light on the next launch. The theme is now saved by name (`light`/`dark`/`system`, `LocalStorageService.saveThemeMode`/`getThemeMode`); older installs' saved true/false still read as dark/light; nothing saved = Light (unchanged default). Test `System survives a restart`. `flutter test` 641/641, analyze clean; demo APK rebuilt and reinstalled on the Redmi.

## 📅 Session Log: 2026-11-27 — Play listing prep, screenshots, 4 bugs fixed

- Committed the manifest change (`ce8bd45`: AD_ID / ad-services permissions removed, auto-backup off). Verified in the built bundle: no advertising-ID permission, signed with the upload key.
- **`PLAY_STORE_LISTING.md`** (repo root): store listing text (short 76/80, full ~1,400/4,000 chars, every claim checked against the code), store settings, and answers for App access, Ads, Advertising ID, Content rating, Target audience (18+), Data safety (each data type, required/optional, purposes; Firebase/Cloudinary are service providers, so nothing is "shared").
- **Play policy risk**: Google Play doesn't allow apps that "facilitate the sale of explosives" or tobacco/nicotine. **Firecrackers** must be turned off in the live catalogue before review (client's call); never list tobacco/gutkha under Paan Patti.
- **8 Play screenshots** in `play_store/screenshots/` (1080×2160, demo data, Firecrackers hidden), taken on the Pixel_9a emulator with `wm size 1080x2160` (Play's max ratio is 2:1; the native 2424 is too tall) and a clean demo status bar.
- **Bugs found and fixed:**
  1. Turning a category off only hid its tile — its products still showed in search and could be bought. `ProductRepositoryImpl.watchProducts`/`searchProducts` now drop products whose category is inactive (combines the product and category streams, so a toggle applies live); Buy Again reads the same browsable list. Admin views unchanged. Regression test in `simulation_backend_test.dart`.
  2. Default warehouse was Nagpur, so a Pune retailer was charged ~₹6,200 delivery until the admin set the location → default is now central Pune (18.5204, 73.8567). **Live already has Nagpur saved** (from the 23 Nov rate test) — set the real warehouse in Admin → Delivery Settings.
  3. Stock alerts re-notified on every app launch (dedupe was in memory only) → alert id is now fixed per product + low/out and checked against the inbox. Test fails on the old code.
  4. Weighed-product price on narrow cards truncated to "from ₹58…" → scales down instead.
- Not fixed: demo orders all display as "#DEMO_ORD" (ids share the first 8 chars; renaming would duplicate orders on the client's existing demo install). Real orders use random ids.
- `flutter analyze` clean, `flutter test` 643/643.
- **Interim brand assets** (client logo still pending): `tool/brand/make_icons.py` draws the login screen's storefront mark (Material Icons, Apache-2.0) white on saffron → launcher icons (legacy + adaptive with monochrome layer, `mipmap-anydpi-v26`), `play_store/icon_512.png`, `play_store/feature_graphic_1024x500.png`. Splash: Android 12+ shows the adaptive icon on cream/dark (`values-v31`, `values-night-v31`), Android 7–11 shows the icon centred (`drawable-v21/launch_background.xml`). Checked on the emulator (the Pixel launcher's dock kept a cached old icon; the app drawer shows the new one).
- **Reviewer account** for Play's App access form signed up in the live app: `niranjanpatil1683+playreview@gmail.com`, shop "Google Play Review" — pending approval. Password given to the user in chat only.
- `play_store/CLIENT_UPDATE.md`: WhatsApp-ready message to the client (firecrackers/tobacco rules + everything still needed, incl. ~12 tester Gmails).
- Rebuilt: Play `.aab` (signed) and the client demo `JyotiKiranaStore-DEMO.apk` (arm64, DEMO_MODE) with everything above.

### ▶ Resume here (stopped 2026-11-27)
- Branch `feature/change-password-settings-tab`; last pushed `a05f285`; `ce8bd45` and later are local only.
- Play `.aab` rebuilt after the fixes above (`build/app/outputs/bundle/release/app-release.aab`, 1.0.0+1, no DEMO_MODE).
- Waiting on Google: identity review → phone verification → closed test (~12 testers' Gmails needed).
- Client: turn off Firecrackers (or agree to), UPI ID/payee, GSTIN + legal name/address, logo/launcher icon/splash + feature graphic, real catalogue, real per-km rate + warehouse location, stock-rule confirmation. The client's DEMO APK predates today's fixes.
- User (admin login, on their phone): approve "Google Play Review" (keep it — Play's reviewer account), turn Firecrackers off, set the real warehouse in Delivery Settings (live still has Nagpur).
- Send the client `play_store/CLIENT_UPDATE.md` and the new demo APK.
- Before launch: delete QA test data in live Firebase (see 2026-11-19 / 11-21 / 11-23 entries) — but not the reviewer account.

---

## 📅 Session Log: 2026-11-29 — Play Console app setup filled in (nothing sent for review)

- Play developer account fully verified. Via Claude in Chrome, saved: privacy policy, Ads/Advertising ID/Government/Financial/Health declarations, Trader status, content rating (IARC terms ticked; "Online content" = Yes), store settings, en-IN store listing + graphics + 8 screenshots (AI assets: "Don't label"), Sign in details (reviewer account), Target audience 18+, Data safety (15 types, nothing shared). App content shows "You're all caught up".
- `PLAY_STORE_LISTING.md`: one line added (Online content = Yes).
- Gotcha: Data safety per-type answers were found blank after first being reported saved; refilled — recheck the App content overview after saving.
- Live-data release APK (x86_64, no DEMO_MODE) built and installed on the Pixel_9a emulator; admin signed in. The emulator was later killed by low system memory. Note: `build/app/outputs/flutter-apk/app-release.apk` is now this x86_64 live build (the client demo is still `JyotiKiranaStore-DEMO.apk`).

### ▶ Resume here
1. Steps for the user in the app (not confirmed done): check "Google Play Review" is approved (Pending was 0 — look in Retailers → Approved); turn the Firecrackers category off; set the real warehouse lat/lng by typing it (emulator GPS says Nagpur); confirm the reviewer login reaches the catalogue.
2. Closed test: need ≥12 tester Gmails and countries (suggest India); upload `build/app/outputs/bundle/release/app-release.aab`, accept Play App Signing; 14 days opted in before production. Sending for review needs the user's OK.
3. Optional: turn off the "Google may use sign-in details for testing" switch; send client `play_store/CLIENT_UPDATE.md`; delete QA test data (not the reviewer account).

---

## 📅 Session Log: 2026-12-01 — Device testing: upgrade install, remaining P1 cases, 5 bugs fixed

- Run on `Pixel_9a` with `DEMO_MODE=true` (no live Firebase writes). **Passed**: upgrade-install keeps login/cart/theme; rapid triple-tap Place Order = one order; UPI screenshot upload; bulk import (quoted comma, decimal kg stock, bad row, double-tap Import); APROF-03 (business details print on the invoice PDF); admin dark mode. SYS-10 by router/code audit only.
- **Fixed**: (1) offline, live-mode Place Order spun forever — it awaited the profile address write, which never completes offline; (2) delivery settings accepted latitude 200 / NaN / Infinity; (3) shared invoice and orders CSV lost their file names (`XFile.fromData` drops `name`) → `core/utils/share_file.dart`; (4) retailer-growth chart repeated month labels; (5) `Infinity` rate crashed the delivery preview.
- `flutter analyze` clean, `flutter test` 652/652. Committed 2026-12-02 as `d0b7684` (atomic stock + offline checkout), `f0de713` (delivery validation, file names, chart, accessibility), `e076b80` (CI workflow + security rules tests), `472a153` (docs). Not pushed. `.vscode/` and `bash.exe.stackdump` deliberately left untracked.
- **Not run on device**: airplane-mode checkout against live-mode (covered by `checkout_screen_test.dart` + `stock_transaction_test.dart`), tab-separated paste (adb sends Tab as a key; parser unit test covers BULK-06).
- **Open**: other Firestore writes still spin while offline ("I Have Paid" without a screenshot, profile sheets, admin saves) though they sync later; Delivery Settings row subtitle mentions "radius… minimum order value" which don't exist; Send Broadcast screen repeats its title as the history heading.
- The Play `.aab` and client demo APK predate these fixes — rebuild before uploading.

### ▶ Resume here (2026-12-02)
- Branch `feature/change-password-settings-tab`, 4 local commits ahead of the last push (`a05f285` + earlier local ones). Push only when asked; the first push also runs the new `.github/workflows/ci.yml`.
- Before any Play upload: rebuild the `.aab` (no `DEMO_MODE`) and bump `pubspec.yaml` to `1.0.0+2` if `+1` was already uploaded; rebuild the client demo APK.
- Re-run `integration_test/retailer_flow_test.dart` on the emulator (checkout changed after its last run).
- Then: closed test (12 testers, 14 days), Firecrackers off in live, real warehouse + per-km rate, delete QA data, client items (UPI ID, GSTIN, logo, catalogue).
- Optional small fixes: offline spinners on "I Have Paid"/profile/admin saves; Delivery Settings subtitle; Send Broadcast duplicate heading.
