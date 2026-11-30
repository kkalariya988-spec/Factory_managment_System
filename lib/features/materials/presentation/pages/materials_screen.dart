import 'package:factory_monitering/app/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:factory_monitering/app/router/route_names.dart';
import 'package:factory_monitering/core/services/navigation_service.dart';
import 'materials_menu_drawer.dart';

class MaterialItemData {
  final String id;
  final String name;
  final String sku;
  final String category; // 'Metal', 'Plastic', 'Chemical', 'Packaging'
  int quantity;
  final int minStock;
  final String unit;
  String status; // 'Available', 'Low Stock', 'Out of Stock'

  MaterialItemData({
    required this.id,
    required this.name,
    required this.sku,
    required this.category,
    required this.quantity,
    required this.minStock,
    required this.unit,
    required this.status,
  });
}

class MaterialsScreen extends StatefulWidget {
  const MaterialsScreen({super.key});

  @override
  State<MaterialsScreen> createState() => _MaterialsScreenState();
}

class _MaterialsScreenState extends State<MaterialsScreen> {
  String _selectedCategory = 'All';
  String _selectedStockStatus = 'All';
  final TextEditingController _searchController = TextEditingController();

  final List<MaterialItemData> _materials = [
    MaterialItemData(
      id: 'M-1',
      name: 'Steel Sheet Coil 2mm',
      sku: 'SKU-100234',
      category: 'Metal',
      quantity: 850,
      minStock: 200,
      unit: 'kg',
      status: 'Available',
    ),
    MaterialItemData(
      id: 'M-2',
      name: 'Aluminum Sheet Coil',
      sku: 'SKU-100114',
      category: 'Metal',
      quantity: 180,
      minStock: 200,
      unit: 'kg',
      status: 'Low Stock',
    ),
    MaterialItemData(
      id: 'M-3',
      name: 'High-Density Polyethylene',
      sku: 'SKU-200451',
      category: 'Plastic',
      quantity: 420,
      minStock: 100,
      unit: 'kg',
      status: 'Available',
    ),
    MaterialItemData(
      id: 'M-4',
      name: 'Industrial Spindle Coolant 50L',
      sku: 'SKU-300112',
      category: 'Chemical',
      quantity: 12,
      minStock: 30,
      unit: 'L',
      status: 'Low Stock',
    ),
    MaterialItemData(
      id: 'M-5',
      name: 'Corrugated Packaging Boxes 50x50',
      sku: 'SKU-400998',
      category: 'Packaging',
      quantity: 0,
      minStock: 50,
      unit: 'pcs',
      status: 'Out of Stock',
    ),
    MaterialItemData(
      id: 'M-6',
      name: 'Polymer Injection Resin',
      sku: 'SKU-200889',
      category: 'Plastic',
      quantity: 310,
      minStock: 150,
      unit: 'kg',
      status: 'Available',
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  int get _totalCount => _materials.length;
  int get _availableCount => _materials.where((m) => m.status == 'Available').length;
  int get _lowStockCount => _materials.where((m) => m.status == 'Low Stock').length;
  int get _outOfStockCount => _materials.where((m) => m.status == 'Out of Stock').length;

  List<MaterialItemData> get _filteredMaterials {
    final query = _searchController.text.trim().toLowerCase();
    return _materials.where((m) {
      final matchesCategory = _selectedCategory == 'All' || m.category.toLowerCase() == _selectedCategory.toLowerCase();
      final matchesStock = _selectedStockStatus == 'All' || m.status.toLowerCase() == _selectedStockStatus.toLowerCase();
      final matchesQuery = query.isEmpty ||
          m.name.toLowerCase().contains(query) ||
          m.sku.toLowerCase().contains(query) ||
          m.category.toLowerCase().contains(query);
      return matchesCategory && matchesStock && matchesQuery;
    }).toList();
  }

  void _showAdjustStockDialog(MaterialItemData item) {
    final qtyController = TextEditingController(text: item.quantity.toString());
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Adjust Stock: ${item.name}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Current SKU: ${item.sku}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 12),
            TextField(
              controller: qtyController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Quantity (${item.unit})',
                border: const OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            onPressed: () {
              final newQty = int.tryParse(qtyController.text.trim()) ?? item.quantity;
              setState(() {
                item.quantity = newQty;
                if (newQty <= 0) {
                  item.status = 'Out of Stock';
                } else if (newQty <= item.minStock) {
                  item.status = 'Low Stock';
                } else {
                  item.status = 'Available';
                }
              });
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Updated ${item.name} quantity to $newQty ${item.unit}')),
              );
            },
            child: const Text('Save', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredMaterials;

    return Scaffold(
      backgroundColor: Colors.white,
      drawer: const MaterialsMenuDrawer(),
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
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Materials',
              style: GoogleFonts.inter(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Manage factory inventory',
              style: GoogleFonts.inter(
                color: Colors.grey[400],
                fontSize: 12,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: AppColors.primary),
            onPressed: () {
              setState(() {
                _selectedCategory = 'All';
                _selectedStockStatus = 'All';
                _searchController.clear();
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Inventory filters reset')),
              );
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
                  // Top Stats Grid - Interactive Taps Filter Stock
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.15,
                    children: [
                      _buildStatCard(
                        'Total Materials',
                        '$_totalCount',
                        Icons.widgets_outlined,
                        const Color(0xFFEFF6FF),
                        const Color(0xFF3B82F6),
                        isActive: _selectedStockStatus == 'All',
                        onTap: () => setState(() => _selectedStockStatus = 'All'),
                      ),
                      _buildStatCard(
                        'Available Stock',
                        '$_availableCount',
                        Icons.inventory_2_outlined,
                        const Color(0xFFF0FDF4),
                        const Color(0xFF22C55E),
                        isActive: _selectedStockStatus == 'Available',
                        onTap: () => setState(() => _selectedStockStatus = 'Available'),
                      ),
                      _buildStatCard(
                        'Low Stock',
                        '$_lowStockCount',
                        Icons.inventory_outlined,
                        const Color(0xFFFFFBEB),
                        const Color(0xFFF59E0B),
                        isActive: _selectedStockStatus == 'Low Stock',
                        onTap: () => setState(() => _selectedStockStatus = 'Low Stock'),
                      ),
                      _buildStatCard(
                        'Out of Stock',
                        '$_outOfStockCount',
                        Icons.remove_shopping_cart_outlined,
                        const Color(0xFFFEF2F2),
                        const Color(0xFFEF4444),
                        isActive: _selectedStockStatus == 'Out of Stock',
                        onTap: () => setState(() => _selectedStockStatus = 'Out of Stock'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Search Bar with Real-time Querying
                  TextField(
                    controller: _searchController,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Search Materials by name or SKU...',
                      hintStyle: TextStyle(color: Colors.grey[400]),
                      prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: () {
                                _searchController.clear();
                                setState(() {});
                              },
                            )
                          : Icon(Icons.qr_code_scanner, color: Colors.grey[400]),
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey[300]!),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.grey[300]!),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Filter Pills
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildFilterPill('All', _selectedCategory == 'All', () {
                          setState(() => _selectedCategory = 'All');
                        }),
                        _buildFilterPill('Metal', _selectedCategory == 'Metal', () {
                          setState(() => _selectedCategory = 'Metal');
                        }),
                        _buildFilterPill('Plastic', _selectedCategory == 'Plastic', () {
                          setState(() => _selectedCategory = 'Plastic');
                        }),
                        _buildFilterPill('Chemical', _selectedCategory == 'Chemical', () {
                          setState(() => _selectedCategory = 'Chemical');
                        }),
                        _buildFilterPill('Packaging', _selectedCategory == 'Packaging', () {
                          setState(() => _selectedCategory = 'Packaging');
                        }),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Material List
                  if (filtered.isEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      alignment: Alignment.center,
                      child: Column(
                        children: [
                          Icon(Icons.inventory_2_outlined, size: 48, color: Colors.grey[400]),
                          const SizedBox(height: 12),
                          Text(
                            'No materials match the selected filters.',
                            style: GoogleFonts.inter(color: Colors.grey[600]),
                          ),
                          const SizedBox(height: 8),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                _selectedCategory = 'All';
                                _selectedStockStatus = 'All';
                                _searchController.clear();
                              });
                            },
                            child: const Text('Clear Filters'),
                          )
                        ],
                      ),
                    )
                  else
                    ...filtered.map((mat) {
                      Color statusColor;
                      Color statusBgColor;
                      switch (mat.status) {
                        case 'Available':
                          statusColor = const Color(0xFF22C55E);
                          statusBgColor = const Color(0xFFF0FDF4);
                          break;
                        case 'Low Stock':
                          statusColor = const Color(0xFFF59E0B);
                          statusBgColor = const Color(0xFFFFFBEB);
                          break;
                        default:
                          statusColor = const Color(0xFFEF4444);
                          statusBgColor = const Color(0xFFFEF2F2);
                          break;
                      }

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: InkWell(
                          onTap: () => _showAdjustStockDialog(mat),
                          borderRadius: BorderRadius.circular(12),
                          child: _buildMaterialItem(
                            mat.name,
                            mat.sku,
                            mat.category,
                            '${mat.quantity} ${mat.unit}',
                            '${mat.minStock} ${mat.unit}',
                            mat.status,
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

          // Add Materials Button pinned at bottom
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () async {
                  final result = await Navigator.pushNamed(context, RouteNames.addMaterial);
                  if (result is Map<String, dynamic>) {
                    setState(() {
                      _materials.add(MaterialItemData(
                        id: 'M-${_materials.length + 1}',
                        name: result['name'] ?? 'New Material',
                        sku: result['sku'] ?? 'SKU-${100000 + _materials.length}',
                        category: result['category'] ?? 'Metal',
                        quantity: int.tryParse(result['quantity']?.toString() ?? '100') ?? 100,
                        minStock: int.tryParse(result['minStock']?.toString() ?? '50') ?? 50,
                        unit: result['unit'] ?? 'kg',
                        status: result['status'] ?? 'Available',
                      ));
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Added ${result['name']} to inventory!')),
                    );
                  }
                },
                icon: const Icon(Icons.add, color: Colors.white, size: 20),
                label: Text(
                  'Add Materials',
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
    IconData icon,
    Color bgColor,
    Color iconColor, {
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
          border: Border.all(color: isActive ? iconColor : Colors.grey[200]!, width: isActive ? 2 : 1),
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
                  Text(
                    title,
                    style: GoogleFonts.inter(fontSize: 11, color: Colors.grey[600], fontWeight: FontWeight.w500),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterPill(String label, bool isSelected, VoidCallback onTap) {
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
        child: Text(
          label,
          style: GoogleFonts.inter(
            color: isSelected ? Colors.white : Colors.black87,
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildMaterialItem(
    String name,
    String sku,
    String category,
    String quantity,
    String minStock,
    String status,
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
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '$sku  •  $category',
                      style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[500]),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusBgColor,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: statusColor),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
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
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Text('Current Stock: ', style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[600])),
                      Flexible(
                        child: Text(
                          quantity,
                          style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Row(
                  children: [
                    Text('Min Level: ', style: GoogleFonts.inter(fontSize: 12, color: Colors.grey[600])),
                    Text(minStock, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.grey[800])),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
