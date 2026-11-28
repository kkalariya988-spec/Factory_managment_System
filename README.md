# Factory Monitoring System

A Flutter application built with Clean Architecture and Feature-First organization for smart industrial factory management, machine health monitoring, material inventory tracking, and operational analytics.

---

## 🏗️ Architecture & Project Structure

The project follows the **Clean Architecture / Feature-First** pattern (matching `stockForge`), separating concerns across **Domain**, **Data**, **Presentation**, and **Core** layers:

```text
lib/
├── app/                  # Application root, Routing, and Theme System
│   ├── app.dart          # MaterialApp configuration
│   ├── router/           # AppRouter & RouteNames
│   └── theme/            # AppColors, AppTypography, AppRadius, AppTheme
├── core/                 # Shared foundations and cross-cutting utilities
│   ├── constants/        # ApiConstants, AppConstants, AssetConstants
│   ├── extensions/       # Context, String, and Numeric helper extensions
│   ├── services/         # NavigationService, StorageService
│   ├── utils/            # Validators, Formatters, Helpers
│   └── widgets/          # AppButton, AppTextField, AppCard, AppDropdown, AppLoader
├── shared/               # Cross-feature layout widgets and global models
│   ├── models/           # ApiResponse, PaginationModel
│   └── widgets/          # AppScaffold, AppTopBar, AppBottomNavigation, SummaryCard
└── features/             # Feature-first domain modules
    ├── alerts/           # Alerts & System Notifications
    ├── auth/             # Authentication (Domain entities, Data models, Pages)
    ├── dashboard/        # Operational Cockpit & Bottom Navigation Shell
    ├── inventory/        # Warehouse Stock & Finished Goods
    ├── machines/         # Fleet Management & CNC Planning (Clean Architecture)
    ├── materials/        # Material Catalog & Stock (Clean Architecture)
    ├── orders/           # Purchase Orders
    ├── production/       # Real-time Line Monitoring & Quality Inspection
    ├── profile/          # User Profiles & User Management
    ├── reports/          # Analytics & Custom Report Generation
    └── suppliers/        # Supplier Directory & Vendor Management
```

---

## 🚀 Key Features

- **Operational Dashboard:** Live OEE (Overall Equipment Effectiveness) tracking (82.5%), target progress, stock level indicators, and energy consumption metrics.
- **Machine Fleet & CNC Planning:** Status tracking (`Running`, `Idle`, `Maintenance`), machine specifications, and CNC job scheduling.
- **Material & Inventory Tracking:** Automatic low-stock calculation (`isLowStock`), warehouse raw materials, and finished goods management.
- **Production & Quality Inspection:** Defect rate analysis, downtime breakdown, and dispatch tracking.
- **Decoupled Named Routing:** All navigation managed via `NavigationService` and `RouteNames` with zero direct file-coupling between screens.
- **Unified Design Tokens:** Centralized theme palette (`AppColors.primary = #2563EB`) and font styles (`AppTypography`).

---

## 🧪 Testing

The project includes unit and widget test suites under `test/`:

- **Unit Tests (`test/unit/`):**
  - `entity_model_test.dart` — Tests `User`, `Machine`, and `MaterialItem` entity business logic and JSON serialization.
  - `utils_test.dart` — Tests form validation (`Validators`) and formatters (`Formatters`).
- **Widget Tests (`test/widget/`):**
  - `screens_test.dart` — Verifies `LoginScreen` and `DashboardScreen` component rendering and layout.

To run the automated tests:
```powershell
flutter test
```

---

## 🛠️ Getting Started

### Prerequisites
- Flutter SDK `^3.13.5` (or higher)
- Dart SDK `^3.13.5`

### Installation
1. Clone the repository:
   ```powershell
   git clone https://github.com/kkalariya988-spec/Factory_managment_System.git
   ```
2. Install dependencies:
   ```powershell
   flutter pub get
   ```
3. Run code analysis:
   ```powershell
   flutter analyze
   ```
4. Run the app:
   ```powershell
   flutter run
   ```

---

## 📖 Component Catalog

Refer to [WIDGETS_GUIDE.md](file:///D:/Factory_monitering/WIDGETS_GUIDE.md) for a catalog of all reusable widgets, shared layout components, and individual feature screens.
