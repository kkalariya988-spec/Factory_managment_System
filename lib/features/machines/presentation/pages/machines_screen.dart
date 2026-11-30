import 'package:factory_monitering/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:factory_monitering/app/router/route_names.dart';
import 'package:factory_monitering/core/services/navigation_service.dart';
import 'machines_menu_drawer.dart';

class MachineItemData {
  final String id;
  final String title;
  final String subtitle;
  final String location;
  String status; // 'Running', 'Idle', 'Stop'
  final String oee;
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;

  MachineItemData({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.location,
    required this.status,
    required this.oee,
    required this.icon,
    required this.iconBgColor,
    required this.iconColor,
  });
}

class MachinesScreen extends StatefulWidget {
  const MachinesScreen({super.key});

  @override
  State<MachinesScreen> createState() => _MachinesScreenState();
}

class _MachinesScreenState extends State<MachinesScreen> {
  String _selectedStatusFilter = 'All';
  bool _isSearchOpen = false;
  final TextEditingController _searchController = TextEditingController();

  final List<MachineItemData> _allMachines = [
    MachineItemData(
      id: 'M-001',
      title: 'Machine 01',
      subtitle: 'CNC Milling machine',
      location: 'Production line 1',
      status: 'Running',
      oee: 'OEE 85%',
      icon: Icons.precision_manufacturing_outlined,
      iconBgColor: const Color(0xFFEFF6FF),
      iconColor: const Color(0xFF3B82F6),
    ),
    MachineItemData(
      id: 'M-002',
      title: 'Machine 02',
      subtitle: 'CNC Lathe Machine',
      location: 'Production line 2',
      status: 'Running',
      oee: 'OEE 78%',
      icon: Icons.factory_outlined,
      iconBgColor: const Color(0xFFF0FDF4),
      iconColor: const Color(0xFF22C55E),
    ),
    MachineItemData(
      id: 'M-003',
      title: 'Machine 03',
      subtitle: 'Drill Press Machine',
      location: 'Production line 3',
      status: 'Idle',
      oee: 'OEE 60%',
      icon: Icons.construction_outlined,
      iconBgColor: const Color(0xFFFFFBEB),
      iconColor: const Color(0xFFF59E0B),
    ),
    MachineItemData(
      id: 'M-004',
      title: 'Machine 04',
      subtitle: 'Laser cutting machine',
      location: 'Production line 4',
      status: 'Stop',
      oee: 'OEE 20%',
      icon: Icons.format_color_fill,
      iconBgColor: const Color(0xFFFEF2F2),
      iconColor: const Color(0xFFEF4444),
    ),
    MachineItemData(
      id: 'M-005',
      title: 'Machine 05',
      subtitle: 'Hydraulic Press 50T',
      location: 'Production line 1',
      status: 'Running',
      oee: 'OEE 89%',
      icon: Icons.precision_manufacturing,
      iconBgColor: const Color(0xFFEFF6FF),
      iconColor: const Color(0xFF3B82F6),
    ),
    MachineItemData(
      id: 'M-006',
      title: 'Machine 06',
      subtitle: 'Surface Grinder Machine',
      location: 'Production line 3',
      status: 'Idle',
      oee: 'OEE 65%',
      icon: Icons.build_outlined,
      iconBgColor: const Color(0xFFFFFBEB),
      iconColor: const Color(0xFFF59E0B),
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  int get _runningCount => _allMachines.where((m) => m.status.toLowerCase() == 'running').length;
  int get _idleCount => _allMachines.where((m) => m.status.toLowerCase() == 'idle').length;
  int get _stopCount => _allMachines.where((m) => m.status.toLowerCase() == 'stop').length;
  int get _totalCount => _allMachines.length;

  List<MachineItemData> get _filteredMachines {
    final query = _searchController.text.trim().toLowerCase();
    return _allMachines.where((machine) {
      final matchesFilter = _selectedStatusFilter == 'All' ||
          machine.status.toLowerCase() == _selectedStatusFilter.toLowerCase();
      final matchesQuery = query.isEmpty ||
          machine.title.toLowerCase().contains(query) ||
          machine.subtitle.toLowerCase().contains(query) ||
          machine.location.toLowerCase().contains(query) ||
          machine.status.toLowerCase().contains(query);
      return matchesFilter && matchesQuery;
    }).toList();
  }

  void _showStatusDialog(MachineItemData machine) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      machine.title,
                      style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(ctx),
                    ),
                  ],
                ),
                Text(
                  '${machine.subtitle} (${machine.location})',
                  style: GoogleFonts.inter(color: Colors.grey[600], fontSize: 13),
                ),
                const SizedBox(height: 16),
                Text(
                  'Change Machine Operating State:',
                  style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),
                ListTile(
                  leading: const Icon(Icons.play_circle_fill, color: Color(0xFF22C55E)),
                  title: const Text('Running'),
                  trailing: machine.status == 'Running' ? const Icon(Icons.check, color: Color(0xFF22C55E)) : null,
                  onTap: () {
                    setState(() => machine.status = 'Running');
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${machine.title} set to Running')),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.pause_circle_filled, color: Color(0xFFF59E0B)),
                  title: const Text('Idle'),
                  trailing: machine.status == 'Idle' ? const Icon(Icons.check, color: Color(0xFFF59E0B)) : null,
                  onTap: () {
                    setState(() => machine.status = 'Idle');
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${machine.title} set to Idle')),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.stop_circle, color: Color(0xFFEF4444)),
                  title: const Text('Stop'),
                  trailing: machine.status == 'Stop' ? const Icon(Icons.check, color: Color(0xFFEF4444)) : null,
                  onTap: () {
                    setState(() => machine.status = 'Stop');
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${machine.title} set to Stop')),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showFilterOptionsSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Filter Machines by Status',
                  style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                for (final filter in ['All', 'Running', 'Idle', 'Stop'])
                  RadioListTile<String>(
                    title: Text(filter),
                    value: filter,
                    groupValue: _selectedStatusFilter,
                    onChanged: (val) {
                      if (val != null) {
                        setState(() => _selectedStatusFilter = val);
                        Navigator.pop(ctx);
                      }
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final runningPct = _totalCount > 0 ? ((_runningCount / _totalCount) * 100).toStringAsFixed(1) : '0';
    final idlePct = _totalCount > 0 ? ((_idleCount / _totalCount) * 100).toStringAsFixed(1) : '0';
    final stopPct = _totalCount > 0 ? ((_stopCount / _totalCount) * 100).toStringAsFixed(1) : '0';

    final filteredList = _filteredMachines;

    return Scaffold(
      backgroundColor: Colors.white,
      drawer: const MachinesMenuDrawer(),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: const Icon(Icons.menu, color: Colors.black),
              onPressed: () => Scaffold.of(context).openDrawer(),
            );
          },
        ),
        title: _isSearchOpen
            ? TextField(
                controller: _searchController,
                autofocus: true,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Search machines...',
                  hintStyle: GoogleFonts.inter(color: Colors.grey[400], fontSize: 14),
                  border: InputBorder.none,
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Machines',
                    style: GoogleFonts.inter(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Monitor all factory machines',
                    style: GoogleFonts.inter(
                      color: Colors.grey[400],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
        actions: [
          IconButton(
            icon: Icon(_isSearchOpen ? Icons.close : Icons.search, color: AppColors.primary),
            onPressed: () {
              setState(() {
                if (_isSearchOpen) {
                  _searchController.clear();
                  _isSearchOpen = false;
                } else {
                  _isSearchOpen = true;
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
                  // Top Stats Grid with interactive tap filters
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.15,
                    children: [
                      _buildStatCard(
                        'Total Machines',
                        '$_totalCount',
                        null,
                        Icons.precision_manufacturing_outlined,
                        const Color(0xFFEFF6FF),
                        const Color(0xFF3B82F6),
                        null,
                        isActive: _selectedStatusFilter == 'All',
                        onTap: () => setState(() => _selectedStatusFilter = 'All'),
                      ),
                      _buildStatCard(
                        'Running',
                        '$_runningCount',
                        '$runningPct%',
                        Icons.play_arrow,
                        const Color(0xFFF0FDF4),
                        const Color(0xFF22C55E),
                        const Color(0xFF22C55E),
                        isActive: _selectedStatusFilter == 'Running',
                        onTap: () => setState(() => _selectedStatusFilter = 'Running'),
                      ),
                      _buildStatCard(
                        'Idle',
                        '$_idleCount',
                        '$idlePct%',
                        Icons.pause,
                        const Color(0xFFFAF5FF),
                        const Color(0xFFA855F7),
                        const Color(0xFFA855F7),
                        isActive: _selectedStatusFilter == 'Idle',
                        onTap: () => setState(() => _selectedStatusFilter = 'Idle'),
                      ),
                      _buildStatCard(
                        'Stop',
                        '$_stopCount',
                        '$stopPct%',
                        Icons.stop,
                        const Color(0xFFFFFBEB),
                        const Color(0xFFEF4444),
                        const Color(0xFFEF4444),
                        isActive: _selectedStatusFilter == 'Stop',
                        onTap: () => setState(() => _selectedStatusFilter = 'Stop'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Filter Pills with working selection
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildFilterPill('All ($_totalCount)', _selectedStatusFilter == 'All', false, () {
                          setState(() => _selectedStatusFilter = 'All');
                        }),
                        _buildFilterPill('Running ($_runningCount)', _selectedStatusFilter == 'Running', false, () {
                          setState(() => _selectedStatusFilter = 'Running');
                        }),
                        _buildFilterPill('Idle ($_idleCount)', _selectedStatusFilter == 'Idle', false, () {
                          setState(() => _selectedStatusFilter = 'Idle');
                        }),
                        _buildFilterPill('Stop ($_stopCount)', _selectedStatusFilter == 'Stop', false, () {
                          setState(() => _selectedStatusFilter = 'Stop');
                        }),
                        _buildFilterPill('Filter', false, true, () {
                          _showFilterOptionsSheet();
                        }),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Machine List
                  if (filteredList.isEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      alignment: Alignment.center,
                      child: Column(
                        children: [
                          Icon(Icons.filter_alt_off, size: 48, color: Colors.grey[400]),
                          const SizedBox(height: 12),
                          Text(
                            'No machines match the filter "$_selectedStatusFilter"',
                            style: GoogleFonts.inter(fontSize: 14, color: Colors.grey[600]),
                          ),
                          const SizedBox(height: 8),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                _selectedStatusFilter = 'All';
                                _searchController.clear();
                              });
                            },
                            child: const Text('Reset Filter'),
                          )
                        ],
                      ),
                    )
                  else
                    ...filteredList.map((machine) {
                      Color statusColor;
                      Color statusBgColor;
                      switch (machine.status.toLowerCase()) {
                        case 'running':
                          statusColor = const Color(0xFF22C55E);
                          statusBgColor = const Color(0xFFF0FDF4);
                          break;
                        case 'idle':
                          statusColor = const Color(0xFFF59E0B);
                          statusBgColor = const Color(0xFFFFFBEB);
                          break;
                        case 'stop':
                        default:
                          statusColor = const Color(0xFFEF4444);
                          statusBgColor = const Color(0xFFFEF2F2);
                          break;
                      }

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: InkWell(
                          onTap: () => _showStatusDialog(machine),
                          borderRadius: BorderRadius.circular(12),
                          child: _buildMachineItem(
                            machine.title,
                            machine.subtitle,
                            machine.location,
                            machine.status,
                            machine.oee,
                            machine.icon,
                            machine.iconBgColor,
                            machine.iconColor,
                            statusColor,
                            statusBgColor,
                          ),
                        ),
                      );
                    }).toList(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // Add New Machine Button pinned at bottom
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () async {
                  final added = await Navigator.pushNamed(context, RouteNames.addMachine);
                  if (added is Map<String, dynamic>) {
                    setState(() {
                      _allMachines.add(MachineItemData(
                        id: 'M-00${_allMachines.length + 1}',
                        title: added['name'] ?? 'New Machine',
                        subtitle: added['type'] ?? 'General Machine',
                        location: added['location'] ?? 'Plant Floor',
                        status: added['status'] ?? 'Running',
                        oee: 'OEE 90%',
                        icon: Icons.precision_manufacturing_outlined,
                        iconBgColor: const Color(0xFFEFF6FF),
                        iconColor: const Color(0xFF3B82F6),
                      ));
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Added ${added['name']} successfully!')),
                    );
                  }
                },
                icon: const Icon(Icons.add, color: Colors.white, size: 20),
                label: Text(
                  'Add New Machine',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    String? pct,
    IconData icon,
    Color bgColor,
    Color iconColor,
    Color? pctColor, {
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isActive ? bgColor.withOpacity(0.35) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isActive ? iconColor : Colors.grey[200]!,
            width: isActive ? 2 : 1,
          ),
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
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: bgColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    value,
                    style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black, height: 1.1),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: GoogleFonts.inter(fontSize: 11, color: Colors.grey[600], fontWeight: FontWeight.w500),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (pct != null) ...[
                        const SizedBox(width: 4),
                        Text(
                          pct,
                          style: GoogleFonts.inter(fontSize: 11, color: pctColor, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterPill(String label, bool isSelected, bool isFilterIcon, VoidCallback onTap) {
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
            if (isFilterIcon) ...[
              const Icon(Icons.filter_alt_outlined, size: 16, color: Colors.black),
              const SizedBox(width: 4),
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

  Widget _buildMachineItem(
    String title,
    String subtitle,
    String location,
    String status,
    String oee,
    IconData icon,
    Color iconBgColor,
    Color iconColor,
    Color statusColor,
    Color statusBgColor,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(fontSize: 13, color: Colors.grey[600]),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.location_on_outlined, size: 14, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      location,
                      style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusBgColor,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: statusColor),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: statusColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      status,
                      style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: statusColor),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                oee,
                style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: statusColor),
              ),
            ],
          ),
          const SizedBox(width: 8),
          const Icon(Icons.arrow_forward_ios, color: Colors.black, size: 14),
        ],
      ),
    );
  }
}
