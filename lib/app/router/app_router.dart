import 'package:flutter/material.dart';
import 'route_names.dart';

// Auth
import '../../features/auth/presentation/pages/login_screen.dart';
import '../../features/auth/presentation/pages/create_account_screen.dart';
import '../../features/auth/presentation/pages/employee_id_login_screen.dart';
import '../../features/auth/presentation/pages/forgot_password_screen.dart';
import '../../features/auth/presentation/pages/otp_verification_screen.dart';
import '../../features/auth/presentation/pages/reset_password_screen.dart';
import '../../features/auth/presentation/pages/success_screen.dart';

// Dashboard & Shell
import '../../features/dashboard/presentation/pages/main_layout.dart';
import '../../features/dashboard/presentation/pages/dashboard_screen.dart';
import '../../features/dashboard/presentation/pages/menu_screen.dart';

// Machines
import '../../features/machines/presentation/pages/machines_screen.dart';
import '../../features/machines/presentation/pages/add_machine_screen.dart';
import '../../features/machines/presentation/pages/cnc_planning_screen.dart';
import '../../features/machines/presentation/pages/add_cnc_plan_screen.dart';

// Materials
import '../../features/materials/presentation/pages/materials_screen.dart';
import '../../features/materials/presentation/pages/add_material_screen.dart';

// Alerts & Notifications
import '../../features/alerts/presentation/pages/alerts_screen.dart';
import '../../features/alerts/presentation/pages/notifications_screen.dart';

// Profile & Users
import '../../features/profile/presentation/pages/profile_screen.dart';
import '../../features/profile/presentation/pages/user_management_screen.dart';

// Inventory & Goods
import '../../features/inventory/presentation/pages/inventory_screen.dart';
import '../../features/inventory/presentation/pages/finished_goods_screen.dart';

// Production & Quality
import '../../features/production/presentation/pages/production_monitoring_screen.dart';
import '../../features/production/presentation/pages/dispatch_tracking_screen.dart';
import '../../features/production/presentation/pages/quality_inspection_screen.dart';

// Orders & Suppliers
import '../../features/orders/presentation/pages/purchase_order_screen.dart';
import '../../features/suppliers/presentation/pages/supplier_management_screen.dart';

// Reports
import '../../features/reports/presentation/pages/reports_analytics_screen.dart';
import '../../features/reports/presentation/pages/generate_report_screen.dart';

class AppRouter {
  AppRouter._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.initial:
      case RouteNames.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case RouteNames.createAccount:
        return MaterialPageRoute(builder: (_) => const CreateAccountScreen());
      case RouteNames.employeeLogin:
        return MaterialPageRoute(builder: (_) => const EmployeeIdLoginScreen());
      case RouteNames.forgotPassword:
        return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());
      case RouteNames.otpVerification:
        return MaterialPageRoute(builder: (_) => const OtpVerificationScreen());
      case RouteNames.resetPassword:
        return MaterialPageRoute(builder: (_) => const ResetPasswordScreen());
      case RouteNames.success:
        return MaterialPageRoute(builder: (_) => const SuccessScreen());

      case RouteNames.mainLayout:
        return MaterialPageRoute(builder: (_) => const MainLayout());
      case RouteNames.dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardScreen());
      case RouteNames.machines:
        return MaterialPageRoute(builder: (_) => const MachinesScreen());
      case RouteNames.addMachine:
        return MaterialPageRoute(builder: (_) => const AddMachineScreen());
      case RouteNames.materials:
        return MaterialPageRoute(builder: (_) => const MaterialsScreen());
      case RouteNames.addMaterial:
        return MaterialPageRoute(builder: (_) => const AddMaterialScreen());
      case RouteNames.alerts:
        return MaterialPageRoute(builder: (_) => const AlertsScreen());
      case RouteNames.profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case RouteNames.inventory:
        return MaterialPageRoute(builder: (_) => const InventoryScreen());
      case RouteNames.finishedGoods:
        return MaterialPageRoute(builder: (_) => const FinishedGoodsScreen());
      case RouteNames.dispatchTracking:
        return MaterialPageRoute(builder: (_) => const DispatchTrackingScreen());
      case RouteNames.purchaseOrder:
        return MaterialPageRoute(builder: (_) => const PurchaseOrderScreen());
      case RouteNames.qualityInspection:
        return MaterialPageRoute(builder: (_) => const QualityInspectionScreen());
      case RouteNames.productionMonitoring:
        return MaterialPageRoute(builder: (_) => const ProductionMonitoringScreen());
      case RouteNames.reportsAnalytics:
        return MaterialPageRoute(builder: (_) => const ReportsAnalyticsScreen());
      case RouteNames.generateReport:
        return MaterialPageRoute(builder: (_) => const GenerateReportScreen());
      case RouteNames.supplierManagement:
        return MaterialPageRoute(builder: (_) => const SupplierManagementScreen());
      case RouteNames.userManagement:
        return MaterialPageRoute(builder: (_) => const UserManagementScreen());
      case RouteNames.cncPlanning:
        return MaterialPageRoute(builder: (_) => const CncPlanningScreen());
      case RouteNames.addCncPlan:
        return MaterialPageRoute(builder: (_) => const AddCncPlanScreen());
      case RouteNames.menu:
        return MaterialPageRoute(builder: (_) => const MenuScreen());
      case RouteNames.notifications:
        return MaterialPageRoute(builder: (_) => const NotificationsScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
