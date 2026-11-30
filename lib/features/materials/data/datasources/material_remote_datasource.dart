import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/material_model.dart';

abstract class MaterialRemoteDataSource {
  Future<List<MaterialModel>> getMaterials();
  Stream<List<MaterialModel>> streamMaterials();
  Future<MaterialModel?> getMaterialById(String id);
  Future<void> addMaterial(MaterialModel material);
  Future<void> updateStock(String id, int quantity);
}

class MaterialRemoteDataSourceImpl implements MaterialRemoteDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final List<MaterialModel> _fallbackMaterials = [
    const MaterialModel(
      id: 'MAT-001',
      name: 'Aluminum Alloy 6061 Bar',
      code: 'AL-6061',
      category: 'Raw Metal',
      quantity: 450,
      unit: 'kg',
      minStockLevel: 100,
      supplier: 'Apex Steel & Alloys',
    ),
    const MaterialModel(
      id: 'MAT-002',
      name: 'Carbon Steel Round Bar 25mm',
      code: 'CS-25MM',
      category: 'Raw Metal',
      quantity: 85,
      unit: 'kg',
      minStockLevel: 150,
      supplier: 'Tata Steel Ltd',
    ),
  ];

  @override
  Future<List<MaterialModel>> getMaterials() async {
    try {
      final snapshot = await _firestore.collection('materials').get();
      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs.map((doc) {
          final data = doc.data();
          data['id'] = data['id'] ?? doc.id;
          return MaterialModel.fromJson(data);
        }).toList();
      }
    } catch (_) {}
    return List.unmodifiable(_fallbackMaterials);
  }

  @override
  Stream<List<MaterialModel>> streamMaterials() {
    return _firestore.collection('materials').snapshots().map((snapshot) {
      if (snapshot.docs.isEmpty) return _fallbackMaterials;
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = data['id'] ?? doc.id;
        return MaterialModel.fromJson(data);
      }).toList();
    }).handleError((_) => _fallbackMaterials);
  }

  @override
  Future<MaterialModel?> getMaterialById(String id) async {
    try {
      final doc = await _firestore.collection('materials').doc(id).get();
      if (doc.exists && doc.data() != null) {
        final data = doc.data()!;
        data['id'] = data['id'] ?? doc.id;
        return MaterialModel.fromJson(data);
      }
    } catch (_) {}
    try {
      return _fallbackMaterials.firstWhere((m) => m.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> addMaterial(MaterialModel material) async {
    try {
      await _firestore.collection('materials').doc(material.id).set(material.toJson());
    } catch (_) {
      _fallbackMaterials.add(material);
    }
  }

  @override
  Future<void> updateStock(String id, int quantity) async {
    try {
      await _firestore.collection('materials').doc(id).update({'quantity': quantity});
    } catch (_) {
      final index = _fallbackMaterials.indexWhere((m) => m.id == id);
      if (index != -1) {
        final item = _fallbackMaterials[index];
        _fallbackMaterials[index] = MaterialModel(
          id: item.id,
          name: item.name,
          code: item.code,
          category: item.category,
          quantity: quantity,
          unit: item.unit,
          minStockLevel: item.minStockLevel,
          supplier: item.supplier,
        );
      }
    }
  }
}
