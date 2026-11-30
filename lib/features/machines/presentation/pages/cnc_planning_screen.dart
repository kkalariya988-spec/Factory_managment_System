import 'package:flutter/material.dart';
import 'package:factory_monitering/app/router/route_names.dart';
import 'package:factory_monitering/core/services/navigation_service.dart';

class CncPlanningScreen extends StatefulWidget {
  const CncPlanningScreen({Key? key}) : super(key: key);

  @override
  State<CncPlanningScreen> createState() => _CncPlanningScreenState();
}

class _CncPlanningScreenState extends State<CncPlanningScreen> {
  int _selectedFilterIndex = 0;
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> _plans = [
    {
      'id': 'Plan - 001',
      'machine': 'CNC Milling machine 01',
      'job': 'Gear Housing',
      'status': 'In Progress',
      'color': Colors.orange,
      'icon': Icons.hardware,
    },
    {
      'id': 'Plan - 012',
      'machine': 'CNC Drilling machine 03',
      'job': 'Bracket',
      'status': 'Completed',
      'color': Colors.green,
      'icon': Icons.build_circle,
    },
    {
      'id': 'Plan - 008',
      'machine': 'CNC Lathe machine 02',
      'job': 'Shaft - 25 mm',
      'status': 'Pending',
      'color': Colors.grey,
      'icon': Icons.precision_manufacturing,
    },
    {
      'id': 'Plan - 004',
      'machine': 'CNC Milling machine 06',
      'job': 'Cover Plate',
      'status': 'In Progress',
      'color': Colors.orange,
      'icon': Icons.hardware,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  int get _inProgressCount => _plans.where((p) => p['status'] == 'In Progress').length;
  int get _completedCount => _plans.where((p) => p['status'] == 'Completed').length;
  int get _pendingCount => _plans.where((p) => p['status'] == 'Pending').length;

  List<String> get _filters => [
        'All (${_plans.length})',
        'In Progress ($_inProgressCount)',
        'Completed ($_completedCount)',
        'Pending ($_pendingCount)'
      ];

  List<Map<String, dynamic>> get _filteredPlans {
    final query = _searchController.text.trim().toLowerCase();
    return _plans.where((plan) {
      bool matchesFilter = true;
      if (_selectedFilterIndex == 1) {
        matchesFilter = plan['status'] == 'In Progress';
      } else if (_selectedFilterIndex == 2) {
        matchesFilter = plan['status'] == 'Completed';
      } else if (_selectedFilterIndex == 3) {
        matchesFilter = plan['status'] == 'Pending';
      }

      final matchesQuery = query.isEmpty ||
          plan['id'].toString().toLowerCase().contains(query) ||
          plan['machine'].toString().toLowerCase().contains(query) ||
          plan['job'].toString().toLowerCase().contains(query);

      return matchesFilter && matchesQuery;
    }).toList();
  }

  void _cycleStatus(Map<String, dynamic> plan) {
    setState(() {
      if (plan['status'] == 'Pending') {
        plan['status'] = 'In Progress';
        plan['color'] = Colors.orange;
      } else if (plan['status'] == 'In Progress') {
        plan['status'] = 'Completed';
        plan['color'] = Colors.green;
      } else {
        plan['status'] = 'Pending';
        plan['color'] = Colors.grey;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${plan['id']} marked as ${plan['status']}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = _filteredPlans;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'CNC Planning',
              style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text(
              'View and manage CNC Plans',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Stats Grid - Tappable filters
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.15,
              children: [
                _buildStatCard(
                  '${_plans.length}',
                  'Total CNC Plans',
                  Colors.blue,
                  Icons.group,
                  isSelected: _selectedFilterIndex == 0,
                  onTap: () => setState(() => _selectedFilterIndex = 0),
                ),
                _buildStatCard(
                  '$_completedCount',
                  'Completed',
                  Colors.green,
                  Icons.check_circle,
                  isSelected: _selectedFilterIndex == 2,
                  onTap: () => setState(() => _selectedFilterIndex = 2),
                ),
                _buildStatCard(
                  '$_inProgressCount',
                  'In Progress',
                  Colors.orange,
                  Icons.access_time_filled,
                  isSelected: _selectedFilterIndex == 1,
                  onTap: () => setState(() => _selectedFilterIndex = 1),
                ),
                _buildStatCard(
                  '$_pendingCount',
                  'Pending',
                  Colors.red,
                  Icons.cancel,
                  isSelected: _selectedFilterIndex == 3,
                  onTap: () => setState(() => _selectedFilterIndex = 3),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Search Bar
            TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search by plan ID, machine or job...',
                hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {});
                        },
                      )
                    : null,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Filter Pills
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(_filters.length, (index) {
                  final isSelected = _selectedFilterIndex == index;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      label: Text(_filters[index]),
                      selected: isSelected,
                      onSelected: (selected) {
                        if (selected) setState(() => _selectedFilterIndex = index);
                      },
                      selectedColor: Colors.blue,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : Colors.black87,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(color: isSelected ? Colors.blue : Colors.grey.shade300),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 16),
            // Plan List
            Expanded(
              child: list.isEmpty
                  ? Center(
                      child: Text(
                        'No CNC plans found',
                        style: TextStyle(color: Colors.grey.shade600),
                      ),
                    )
                  : ListView.builder(
                      itemCount: list.length,
                      itemBuilder: (context, index) {
                        final plan = list[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(plan['icon'], color: Colors.blue.shade900),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          plan['id'],
                                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                        ),
                                        InkWell(
                                          onTap: () => _cycleStatus(plan),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: (plan['color'] as Color).withOpacity(0.2),
                                              borderRadius: BorderRadius.circular(4),
                                            ),
                                            child: Text(
                                              plan['status'],
                                              style: TextStyle(
                                                color: plan['color'],
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      plan['machine'],
                                      style: const TextStyle(color: Colors.grey),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Job : ${plan['job']}',
                                      style: TextStyle(color: Colors.blue.shade900, fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
            // Bottom Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () async {
                  final newPlan = await Navigator.pushNamed(context, RouteNames.addCncPlan);
                  if (newPlan is Map<String, dynamic>) {
                    setState(() {
                      _plans.add({
                        'id': 'Plan - 00${_plans.length + 1}',
                        'machine': newPlan['machine'] ?? 'CNC Milling machine',
                        'job': newPlan['job'] ?? 'Custom Job',
                        'status': 'Pending',
                        'color': Colors.grey,
                        'icon': Icons.precision_manufacturing,
                      });
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('New CNC plan added successfully!')),
                    );
                  }
                },
                icon: const Icon(Icons.add, color: Colors.white),
                label: const Text('Add CNC plan', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
    String count,
    String label,
    Color color,
    IconData icon, {
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.08) : Colors.white,
          border: Border.all(color: isSelected ? color : Colors.grey.shade300, width: isSelected ? 2 : 1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(count, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18), overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 2),
                  Text(label, style: const TextStyle(color: Colors.grey, fontSize: 11), overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
