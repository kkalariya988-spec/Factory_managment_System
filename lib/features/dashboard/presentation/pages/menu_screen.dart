import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:factory_monitering/features/auth/presentation/pages/login_screen.dart';
import 'package:factory_monitering/features/machines/presentation/pages/machines_screen.dart';
import 'package:factory_monitering/features/machines/presentation/pages/cnc_planning_screen.dart';
import 'package:factory_monitering/features/materials/presentation/pages/materials_screen.dart';
import 'package:factory_monitering/features/production/presentation/pages/production_monitoring_screen.dart';
import 'package:factory_monitering/features/production/presentation/pages/quality_inspection_screen.dart';
import 'package:factory_monitering/features/production/presentation/pages/dispatch_tracking_screen.dart';
import 'package:factory_monitering/features/inventory/presentation/pages/finished_goods_screen.dart';
import 'package:factory_monitering/features/inventory/presentation/pages/inventory_screen.dart';
import 'package:factory_monitering/features/suppliers/presentation/pages/supplier_management_screen.dart';
import 'package:factory_monitering/features/orders/presentation/pages/purchase_order_screen.dart';
import 'package:factory_monitering/features/profile/presentation/pages/user_management_screen.dart';
import 'package:factory_monitering/features/reports/presentation/pages/reports_analytics_screen.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  bool _machinesExpanded = false;
  bool _materialsExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'MENU',
          style: GoogleFonts.inter(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('MAIN NAVIGATION'),
              const SizedBox(height: 8),
              _buildMenuItem(
                icon: Icons.precision_manufacturing_outlined,
                title: 'Machines',
                isExpandable: true,
                isExpanded: _machinesExpanded,
                onTap: () {
                  setState(() {
                    _machinesExpanded = !_machinesExpanded;
                  });
                },
              ),
              if (_machinesExpanded) ...[
                _buildSubMenuItem('Machines List', () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const MachinesScreen()));
                }),
                _buildSubMenuItem('Production Monitoring', () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const ProductionMonitoringScreen()));
                }),
                _buildSubMenuItem('Quality Inspection', () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const QualityInspectionScreen()));
                }),
                _buildSubMenuItem('Finished Goods', () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const FinishedGoodsScreen()));
                }),
                _buildSubMenuItem('Dispatch Tracking', () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const DispatchTrackingScreen()));
                }),
              ],
              const SizedBox(height: 8),
              _buildMenuItem(
                icon: Icons.inventory_2_outlined,
                title: 'Materials',
                isExpandable: true,
                isExpanded: _materialsExpanded,
                onTap: () {
                  setState(() {
                    _materialsExpanded = !_materialsExpanded;
                  });
                },
              ),
              if (_materialsExpanded) ...[
                _buildSubMenuItem('Materials List', () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const MaterialsScreen()));
                }),
                _buildSubMenuItem('Supplier Management', () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const SupplierManagementScreen()));
                }),
                _buildSubMenuItem('Purchase Orders', () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const PurchaseOrderScreen()));
                }),
                _buildSubMenuItem('Inventory Tracking', () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const InventoryScreen()));
                }),
              ],
              const SizedBox(height: 24),
              _buildSectionTitle('OPERATIONS & PLANNING'),
              const SizedBox(height: 8),
              _buildMenuItem(
                icon: Icons.settings_suggest_outlined,
                title: 'CNC Planning',
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const CncPlanningScreen()));
                },
              ),
              const SizedBox(height: 8),
              _buildMenuItem(
                icon: Icons.analytics_outlined,
                title: 'Reports & Analytics',
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const ReportsAnalyticsScreen()));
                },
              ),
              const SizedBox(height: 24),
              _buildSectionTitle('ADMINISTRATION'),
              const SizedBox(height: 8),
              _buildMenuItem(
                icon: Icons.manage_accounts_outlined,
                title: 'User Management',
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const UserManagementScreen()));
                },
              ),
              const SizedBox(height: 32),
              Center(
                child: TextButton.icon(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                      (route) => false,
                    );
                  },
                  icon: const Icon(Icons.logout, color: Colors.red),
                  label: Text(
                    'Logout',
                    style: GoogleFonts.inter(
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: Colors.grey[500],
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    bool isExpandable = false,
    bool isExpanded = false,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: const Color(0xFF2563EB)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
            if (isExpandable)
              Icon(
                isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                size: 20,
                color: Colors.grey[600],
              )
            else
              Icon(
                Icons.chevron_right,
                size: 20,
                color: Colors.grey[400],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubMenuItem(String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.only(left: 44, right: 12, top: 10, bottom: 10),
        child: Row(
          children: [
            Container(
              width: 4,
              height: 4,
              decoration: const BoxDecoration(
                color: Color(0xFF2563EB),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: Colors.grey[700],
                ),
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: 16,
              color: Colors.grey[400],
            ),
          ],
        ),
      ),
    );
  }
}
