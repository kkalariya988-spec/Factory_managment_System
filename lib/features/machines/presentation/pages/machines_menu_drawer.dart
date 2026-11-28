import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:factory_monitering/app/router/route_names.dart';
import 'package:factory_monitering/core/services/navigation_service.dart';

class MachinesMenuDrawer extends StatelessWidget {
  const MachinesMenuDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      width: MediaQuery.of(context).size.width * 0.75,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.zero,
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 16.0, top: 12.0, bottom: 12.0),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey[200],
                ),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black, size: 20),
                  onPressed: () => NavigationService.goBack(),
                  constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
                  padding: EdgeInsets.zero,
                ),
              ),
            ),
            const Divider(height: 1, color: Color(0xFFEEEEEE)),
            _buildDrawerItem(
              title: 'Production Monitoring',
              onTap: () {
                NavigationService.goBack();
                NavigationService.navigateTo(RouteNames.productionMonitoring);
              },
            ),
            const Divider(height: 1, color: Color(0xFFEEEEEE)),
            _buildDrawerItem(
              title: 'Quality Inspection',
              onTap: () {
                NavigationService.goBack();
                NavigationService.navigateTo(RouteNames.qualityInspection);
              },
            ),
            const Divider(height: 1, color: Color(0xFFEEEEEE)),
            _buildDrawerItem(
              title: 'Finished Goods',
              onTap: () {
                NavigationService.goBack();
                NavigationService.navigateTo(RouteNames.finishedGoods);
              },
            ),
            const Divider(height: 1, color: Color(0xFFEEEEEE)),
            _buildDrawerItem(
              title: 'Dispatch Tracking',
              onTap: () {
                NavigationService.goBack();
                NavigationService.navigateTo(RouteNames.dispatchTracking);
              },
            ),
            const Divider(height: 1, color: Color(0xFFEEEEEE)),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem({required String title, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
            const Icon(Icons.chevron_right, size: 20, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
