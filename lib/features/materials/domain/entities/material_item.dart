class MaterialItem {
  final String id;
  final String name;
  final String code;
  final String category;
  final int quantity;
  final String unit;
  final int minStockLevel;
  final String supplier;

  const MaterialItem({
    required this.id,
    required this.name,
    required this.code,
    required this.category,
    required this.quantity,
    required this.unit,
    required this.minStockLevel,
    required this.supplier,
  });

  bool get isLowStock => quantity <= minStockLevel;
}
