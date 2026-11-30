import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/machine_model.dart';

abstract class MachineRemoteDataSource {
  Future<List<MachineModel>> getMachines();
  Stream<List<MachineModel>> streamMachines();
  Future<MachineModel?> getMachineById(String id);
  Future<void> addMachine(MachineModel machine);
  Future<void> updateMachineStatus(String id, String status);
}

class MachineRemoteDataSourceImpl implements MachineRemoteDataSource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final List<MachineModel> _fallbackMachines = [
    const MachineModel(
      id: 'M-001',
      name: 'CNC Milling Machine 01',
      code: 'CNC-M01',
      type: 'Milling',
      status: 'Running',
      efficiency: 92.4,
      location: 'Section A - Bay 3',
    ),
    const MachineModel(
      id: 'M-002',
      name: 'Hydraulic Press 04',
      code: 'HYD-P04',
      type: 'Press',
      status: 'Idle',
      efficiency: 81.0,
      location: 'Section B - Bay 1',
    ),
    const MachineModel(
      id: 'M-003',
      name: 'Laser Cutting Unit 02',
      code: 'LSR-C02',
      type: 'Cutting',
      status: 'Running',
      efficiency: 96.8,
      location: 'Section A - Bay 5',
    ),
  ];

  @override
  Future<List<MachineModel>> getMachines() async {
    try {
      final snapshot = await _firestore.collection('machines').get();
      if (snapshot.docs.isNotEmpty) {
        return snapshot.docs.map((doc) {
          final data = doc.data();
          data['id'] = data['id'] ?? doc.id;
          return MachineModel.fromJson(data);
        }).toList();
      }
    } catch (_) {}
    return List.unmodifiable(_fallbackMachines);
  }

  @override
  Stream<List<MachineModel>> streamMachines() {
    return _firestore.collection('machines').snapshots().map((snapshot) {
      if (snapshot.docs.isEmpty) return _fallbackMachines;
      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = data['id'] ?? doc.id;
        return MachineModel.fromJson(data);
      }).toList();
    }).handleError((_) => _fallbackMachines);
  }

  @override
  Future<MachineModel?> getMachineById(String id) async {
    try {
      final doc = await _firestore.collection('machines').doc(id).get();
      if (doc.exists && doc.data() != null) {
        final data = doc.data()!;
        data['id'] = data['id'] ?? doc.id;
        return MachineModel.fromJson(data);
      }
    } catch (_) {}
    try {
      return _fallbackMachines.firstWhere((m) => m.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> addMachine(MachineModel machine) async {
    try {
      await _firestore.collection('machines').doc(machine.id).set(machine.toJson());
    } catch (_) {
      _fallbackMachines.add(machine);
    }
  }

  @override
  Future<void> updateMachineStatus(String id, String status) async {
    try {
      await _firestore.collection('machines').doc(id).update({'status': status});
    } catch (_) {}
  }
}
