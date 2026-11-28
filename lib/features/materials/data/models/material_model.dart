import '../../domain/entities/material_item.dart';

class MaterialModel extends MaterialItem {
  const MaterialModel({
    required super.id,
    required super.name,
    required super.code,
    required super.category,
    required super.quantity,
    required super.unit,
    required super.minStockLevel,
    required super.supplier,
  });

  factory MaterialModel.fromJson(Map<String, dynamic> json) {
    return MaterialModel(
      id: json['id'] as String,
      name: json['name'] as String,
      code: json['code'] as String,
      category: json['category'] as String,
      quantity: json['quantity'] as int,
      unit: json['unit'] as String,
      minStockLevel: json['min_stock_level'] as int,
      supplier: json['supplier'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'code': code,
      'category': category,
      'quantity': quantity,
      'unit': unit,
      'min_stock_level': minStockLevel,
      'supplier': supplier,
    };
  }
}
