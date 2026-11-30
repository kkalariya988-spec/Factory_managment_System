import '../../domain/entities/material_item.dart';
import '../../domain/repositories/material_repository.dart';
import '../datasources/material_remote_datasource.dart';
import '../models/material_model.dart';

class MaterialRepositoryImpl implements MaterialRepository {
  final MaterialRemoteDataSource remoteDataSource;

  MaterialRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<MaterialItem>> getMaterials() async {
    return remoteDataSource.getMaterials();
  }

  @override
  Future<MaterialItem?> getMaterialById(String id) async {
    return remoteDataSource.getMaterialById(id);
  }

  @override
  Future<void> addMaterial(MaterialItem material) async {
    final model = MaterialModel(
      id: material.id,
      name: material.name,
      code: material.code,
      category: material.category,
      quantity: material.quantity,
      unit: material.unit,
      minStockLevel: material.minStockLevel,
      supplier: material.supplier,
    );
    await remoteDataSource.addMaterial(model);
  }

  @override
  Future<void> updateStock(String id, int quantity) async {
    await remoteDataSource.updateStock(id, quantity);
  }
}
