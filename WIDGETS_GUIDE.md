# Factory Monitoring System - Widget Reference Guide

This document provides a comprehensive catalog of all Flutter widgets and architectural layers used across **Factory Monitoring**, detailing the file location, widget class, widget type, purpose, and key properties/usage.

---

## Table of Contents
1. [Core & Reusable UI Widgets](#1-core--reusable-ui-widgets)
2. [Shared Layout & Scaffold Widgets](#2-shared-layout--scaffold-widgets)
3. [Design System & Foundation](#3-design-system--foundation)
4. [Feature Screens by Module](#4-feature-screens-by-module)
   - [Authentication](#authentication)
   - [Dashboard & Shell](#dashboard--shell)
   - [Machines & CNC Planning](#machines--cnc-planning)
   - [Materials & Inventory](#materials--inventory)
   - [Production & Quality Inspection](#production--quality-inspection)
   - [Orders & Suppliers](#orders--suppliers)
   - [Reports & Analytics](#reports--analytics)
   - [Alerts & Notifications](#alerts--notifications)
   - [Profile & User Management](#profile--user-management)
5. [Summary Architecture Matrix](#5-summary-architecture-matrix)

---

## 1. Core & Reusable UI Widgets
Location: `lib/core/widgets/`

| Widget Name | Type | File Path | Purpose & Description | Key Props / Parameters |
| :--- | :--- | :--- | :--- | :--- |
| **`AppButton`** | `StatelessWidget` | `lib/core/widgets/app_button.dart` | Standardized primary or outlined action button with loading spinner state and optional leading icon. | `text`, `onPressed`, `isLoading`, `isOutlined`, `icon` |
| **`AppCard`** | `StatelessWidget` | `lib/core/widgets/app_card.dart` | Base surface container styled with border radius, custom border, subtle elevation shadow, and optional tap callback. | `child`, `padding`, `onTap` |
| **`AppDropdown<T>`** | `StatelessWidget` | `lib/core/widgets/app_dropdown.dart` | Form dropdown field wrapper with an optional field label, validator support, and custom border decoration. | `label`, `hint`, `value`, `items`, `onChanged`, `validator` |
| **`AppTextField`** | `StatelessWidget` | `lib/core/widgets/app_text_field.dart` | Form text input supporting obscuring (passwords), multi-line text, validation error styling, and prefix/suffix widgets. | `label`, `hint`, `controller`, `obscureText`, `keyboardType`, `validator`, `prefixIcon`, `suffixIcon`, `maxLines` |
| **`AppLoader`** | `StatelessWidget` | `lib/core/widgets/app_loader.dart` | Centered circular loading indicator with brand styling and an optional status/loading message text. | `message` |
| **`AppError`** | `StatelessWidget` | `lib/core/widgets/app_error.dart` | Error state presentation showing an error icon, error message, and an optional retry action button. | `message`, `onRetry` |
| **`AppEmptyState`** | `StatelessWidget` | `lib/core/widgets/app_empty_state.dart` | Generic placeholder view displayed when lists or sections have no data; includes icon, title, description, and action button. | `title`, `description`, `icon`, `action` |

---

## 2. Shared Layout & Scaffold Widgets
Location: `lib/shared/widgets/`

| Widget Name | Type | File Path | Purpose & Description | Key Props / Parameters |
| :--- | :--- | :--- | :--- | :--- |
| **`AppScaffold`** | `StatelessWidget` | `lib/shared/widgets/app_scaffold.dart` | Global screen scaffold container providing uniform background coloring, consistent top bar, and optional navigation bar integration. | `body`, `topBar`, `bottomNav`, `drawer` |
| **`AppTopBar`** | `StatelessWidget` | `lib/shared/widgets/app_top_bar.dart` | Universal application header bar with back navigation, screen title, and trailing actions. | `title`, `showBackButton`, `actions`, `leading` |
| **`AppBottomNavigation`** | `StatelessWidget` | `lib/shared/widgets/app_bottom_navigation.dart` | Reusable bottom navigation bar with active state indicator and tap routing callbacks. | `currentIndex`, `onTap` |
| **`SummaryCard`** | `StatelessWidget` | `lib/shared/widgets/summary_card.dart` | Metric card displaying an icon, title label, primary value statistic, and trend delta indicators. | `title`, `value`, `icon`, `trend`, `color` |
| **`DataTableCard`** | `StatelessWidget` | `lib/shared/widgets/data_table_card.dart` | Structured card housing table rows, columns, and pagination indicators. | `columns`, `rows`, `onRowTap` |

---

## 3. Design System & Foundation
Location: `lib/app/theme/`

- **`AppColors`** (`lib/app/theme/app_colors.dart`): Primary brand blue (`#2563EB`), Navy blue header accents (`#1E3A8A`), text tokens (`textPrimary`, `textSecondary`, `placeholder`), background and card surface definitions, and status colors (`success`, `warning`, `error`, `info`).
- **`AppTypography`** (`lib/app/theme/app_typography.dart`): Clean hierarchy for `displayLarge`, `headlineMedium`, `titleLarge`, `bodyMedium`, and `labelLarge` using the Inter font family.
- **`AppRadius`** (`lib/app/theme/app_radius.dart`): Standard corner radii (`borderSm`, `borderMd`, `borderLg`, `borderFull`).
- **`AppSpacing`** (`lib/app/theme/app_spacing.dart`): Standard layout margins and padding sizes (`xs`, `sm`, `md`, `lg`, `xl`).

---

## 4. Feature Screens by Module

### Authentication
Location: `lib/features/auth/presentation/pages/`
- **`LoginScreen`**: Primary entrypoint supporting email & password login, navigation to employee ID login, and signup.
- **`EmployeeIdLoginScreen`**: Specialized authentication using employee identification codes.
- **`CreateAccountScreen`**: User onboarding form specifying employee department, role, email, and password.
- **`ForgotPasswordScreen`**: Email input flow initiating the OTP verification cycle.
- **`OtpVerificationScreen`**: 6-digit verification code input fields with focus traversal.
- **`ResetPasswordScreen`**: Secure password reset with confirmation validation.
- **`SuccessScreen`**: Confirmation modal with direct navigation back to login.

### Dashboard & Shell
Location: `lib/features/dashboard/presentation/pages/`
- **`MainLayout`**: Root scaffold featuring the persistent 5-tab Bottom Navigation bar (Dashboard, Machines, Materials, Alerts, Profile).
- **`DashboardScreen`**: Primary operational cockpit tracking Overall Equipment Effectiveness (OEE), Production Target progress (1,248 / 1,600 units), Stock Levels, and Energy Consumption (kWh).
- **`MenuScreen`**: Expandable quick-navigation drawer and administrative hub.

### Machines & CNC Planning
Location: `lib/features/machines/presentation/pages/`
- **`MachinesScreen`**: Machine fleet list showing status badges (`Running`, `Idle`, `Maintenance`), efficiency ratings, and search.
- **`AddMachineScreen`**: Form for onboarding new equipment (name, model, location, category).
- **`CncPlanningScreen`**: Planning calendar and CNC operational sequence management.
- **`AddCncPlanScreen`**: CNC plan creator for batch assignments.
- **`MachinesMenuDrawer`**: Machine sub-feature navigation drawer.

### Materials & Inventory
Location: `lib/features/materials/` & `lib/features/inventory/`
- **`MaterialsScreen`**: Raw material items, availability counts, and supplier listings.
- **`AddMaterialScreen`**: Material catalog input form.
- **`MaterialsMenuDrawer`**: Drawer connecting materials, purchase orders, and inventory.
- **`InventoryScreen`**: Warehouse stock levels and alert indicators.
- **`FinishedGoodsScreen`**: Output inventory ready for packaging and dispatch.

### Production & Quality Inspection
Location: `lib/features/production/presentation/pages/`
- **`ProductionMonitoringScreen`**: Live production output, run times, and bottleneck tracking.
- **`QualityInspectionScreen`**: Quality check metrics, defect categorization, and inspection logs.
- **`DispatchTrackingScreen`**: Delivery schedules, carrier status, and tracking codes.

### Orders & Suppliers
Location: `lib/features/orders/` & `lib/features/suppliers/`
- **`PurchaseOrderScreen`**: Purchase requisitions and approval statuses.
- **`SupplierManagementScreen`**: Supplier directory, contact information, and delivery reliability metrics.

### Reports & Analytics
Location: `lib/features/reports/presentation/pages/`
- **`ReportsAnalyticsScreen`**: Analytics graphs for production efficiency, downtime analysis, and defect breakdowns.
- **`GenerateReportScreen`**: Custom report generation utility with date and filter selection.

### Alerts & Notifications
Location: `lib/features/alerts/presentation/pages/`
- **`AlertsScreen`**: Critical factory threshold alerts (temperature, downtime, stock-outs).
- **`NotificationsScreen`**: Shift handover updates and system notifications.

### Profile & User Management
Location: `lib/features/profile/presentation/pages/`
- **`ProfileScreen`**: Account settings, user role, and logout action.
- **`UserManagementScreen`**: Administrative operator and supervisor permissions console.

---

## 5. Summary Architecture Matrix

| Layer | Responsibility | Key Classes / Folders |
| :--- | :--- | :--- |
| **Domain** | Pure business rules, entities, and repository contracts | `User`, `Machine`, `MaterialItem`, `AuthRepository`, `MachineRepository` |
| **Data** | Serialization, remote API clients, and repository implementations | `UserModel`, `MachineModel`, `AuthRemoteDataSource`, `MachineRepositoryImpl` |
| **Presentation** | Pages, widgets, forms, and responsive UI components | `LoginScreen`, `DashboardScreen`, `MachinesScreen`, `AppTextField`, `AppButton` |
| **App Routing** | Declarative named routing and global navigation service | `AppRouter`, `RouteNames`, `NavigationService` |
| **Core** | Reusable utils, formatters, validators, extensions, and constants | `Validators`, `Formatters`, `AppColors`, `AppTypography`, `AppConstants` |
