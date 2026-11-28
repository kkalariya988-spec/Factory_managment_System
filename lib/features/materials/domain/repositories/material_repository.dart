import '../entities/material_item.dart';

abstract class MaterialRepository {
  Future<List<MaterialItem>> getMaterials();
  Future<MaterialItem?> getMaterialById(String id);
  Future<void> addMaterial(MaterialItem material);
  Future<void> updateStock(String id, int quantity);
}
