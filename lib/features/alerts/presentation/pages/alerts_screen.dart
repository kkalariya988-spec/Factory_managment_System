import 'package:factory_monitering/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AlertItemData {
  final String id;
  final String title;
  final String subtitle;
  final String? badge;
  final String description;
  final String time;
  final IconData icon;
  final IconData? actionIcon;
  final Color color;
  final Color bgColor;
  final String severity; // 'Critical', 'Warning', 'Information'
  bool isAcknowledged;

  AlertItemData({
    required this.id,
    required this.title,
    required this.subtitle,
    this.badge,
    required this.description,
    required this.time,
    required this.icon,
    this.actionIcon,
    required this.color,
    required this.bgColor,
    required this.severity,
    this.isAcknowledged = false,
  });
}

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  String _selectedSeverity = 'All';
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  final List<AlertItemData> _alerts = [
    AlertItemData(
      id: 'ALT-1',
      title: 'Machine',
      subtitle: 'CNC Milling - Unit 4',
      badge: 'Temperature Critical',
      description: 'Spindle temperature exceeded 110 C (114.8 C). Immediate action required.',
      time: '11:45 AM, Jun 28',
      icon: Icons.precision_manufacturing_outlined,
      actionIcon: Icons.thermostat_outlined,
      color: const Color(0xFFEF4444),
      bgColor: const Color(0xFFFEF2F2),
      severity: 'Critical',
    ),
    AlertItemData(
      id: 'ALT-2',
      title: 'Assembly Line 3 - Robot',
      subtitle: 'Low Coolant Level',
      badge: 'Warning',
      description: 'Coolant low below 15% threshold. Refill recommended before shift end.',
      time: '11:32 AM',
      icon: Icons.construction_outlined,
      color: const Color(0xFFF59E0B),
      bgColor: const Color(0xFFFFFBEB),
      severity: 'Warning',
    ),
    AlertItemData(
      id: 'ALT-3',
      title: 'HVAC System - B3',
      subtitle: 'Maintenance Reminder',
      badge: 'Information',
      description: 'Scheduled filter replacement due today for Bay B air circulation.',
      time: '10:55 AM',
      icon: Icons.info_outline,
      color: const Color(0xFF3B82F6),
      bgColor: const Color(0xFFEFF6FF),
      severity: 'Information',
    ),
    AlertItemData(
      id: 'ALT-4',
      title: 'Raw Material Section',
      subtitle: 'Stock Depleted',
      badge: 'Critical',
      description: 'Packaging boxes inventory is down to 0 units. Replenish purchase order.',
      time: '09:20 AM',
      icon: Icons.inventory_2_outlined,
      color: const Color(0xFFEF4444),
      bgColor: const Color(0xFFFEF2F2),
      severity: 'Critical',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<AlertItemData> get _filteredAlerts {
    final query = _searchController.text.trim().toLowerCase();
    return _alerts.where((a) {
      final matchesSev = _selectedSeverity == 'All' || a.severity.toLowerCase() == _selectedSeverity.toLowerCase();
      final matchesQuery = query.isEmpty ||
          a.title.toLowerCase().contains(query) ||
          a.subtitle.toLowerCase().contains(query) ||
          a.description.toLowerCase().contains(query);
      return matchesSev && matchesQuery;
    }).toList();
  }

  void _acknowledgeAlert(AlertItemData item) {
    setState(() {
      item.isAcknowledged = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Acknowledged alert for ${item.subtitle}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredAlerts;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ),
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search factory alerts...',
                  hintStyle: GoogleFonts.inter(color: Colors.grey[400], fontSize: 14),
                  border: InputBorder.none,
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Alerts',
                    style: GoogleFonts.inter(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Stay updated with factory alerts',
                    style: GoogleFonts.inter(
                      color: Colors.grey[400],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search, color: AppColors.primary),
            onPressed: () {
              setState(() {
                if (_isSearching) {
                  _searchController.clear();
                  _isSearching = false;
                } else {
                  _isSearching = true;
                }
              });
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Filter Pills with working severity selection
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildFilterPill('All (${_alerts.length})', _selectedSeverity == 'All', null, () {
                          setState(() => _selectedSeverity = 'All');
                        }),
                        _buildFilterPill('Critical', _selectedSeverity == 'Critical', const Color(0xFFEF4444), () {
                          setState(() => _selectedSeverity = 'Critical');
                        }),
                        _buildFilterPill('Warning', _selectedSeverity == 'Warning', const Color(0xFFF59E0B), () {
                          setState(() => _selectedSeverity = 'Warning');
                        }),
                        _buildFilterPill('Information', _selectedSeverity == 'Information', const Color(0xFF3B82F6), () {
                          setState(() => _selectedSeverity = 'Information');
                        }),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Alert List
                  if (filtered.isEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      alignment: Alignment.center,
                      child: Column(
                        children: [
                          Icon(Icons.notifications_none, size: 48, color: Colors.grey[400]),
                          const SizedBox(height: 12),
                          Text(
                            'No alerts matching filter "$_selectedSeverity"',
                            style: GoogleFonts.inter(color: Colors.grey[600]),
                          ),
                          const SizedBox(height: 8),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                _selectedSeverity = 'All';
                                _searchController.clear();
                              });
                            },
                            child: const Text('Reset Alert Filters'),
                          )
                        ],
                      ),
                    )
                  else
                    ...filtered.map((alert) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: _buildAlertItem(alert),
                      );
                    }).toList(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterPill(String label, bool isSelected, Color? dotColor, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? AppColors.primary : Colors.grey[300]!),
        ),
        child: Row(
          children: [
            if (dotColor != null) ...[
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : dotColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: GoogleFonts.inter(
                color: isSelected ? Colors.white : Colors.black87,
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAlertItem(AlertItemData item) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: item.isAcknowledged ? Colors.grey[200]! : item.color.withOpacity(0.35)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: item.bgColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(item.icon, color: item.color, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item.title,
                          style: GoogleFonts.inter(fontSize: 13, color: Colors.grey[600], fontWeight: FontWeight.w500),
                        ),
                        Text(
                          item.time,
                          style: GoogleFonts.inter(fontSize: 11, color: Colors.grey[400]),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.subtitle,
                      style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            item.description,
            style: GoogleFonts.inter(fontSize: 13, color: Colors.grey[700], height: 1.4),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: item.bgColor,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  item.badge ?? item.severity,
                  style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: item.color),
                ),
              ),
              ElevatedButton.icon(
                onPressed: item.isAcknowledged ? null : () => _acknowledgeAlert(item),
                style: ElevatedButton.styleFrom(
                  backgroundColor: item.isAcknowledged ? Colors.grey[300] : item.color,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                ),
                icon: Icon(item.isAcknowledged ? Icons.check : Icons.done_all, size: 14, color: Colors.white),
                label: Text(
                  item.isAcknowledged ? 'Acknowledged' : 'Acknowledge',
                  style: GoogleFonts.inter(fontSize: 11, color: Colors.white, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
