import '../models/machine_model.dart';

abstract class MachineRemoteDataSource {
  Future<List<MachineModel>> getMachines();
  Future<MachineModel?> getMachineById(String id);
  Future<void> addMachine(MachineModel machine);
  Future<void> updateMachineStatus(String id, String status);
}

class MachineRemoteDataSourceImpl implements MachineRemoteDataSource {
  final List<MachineModel> _mockMachines = [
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
    await Future.delayed(const Duration(milliseconds: 200));
    return List.unmodifiable(_mockMachines);
  }

  @override
  Future<MachineModel?> getMachineById(String id) async {
    await Future.delayed(const Duration(milliseconds: 100));
    try {
      return _mockMachines.firstWhere((m) => m.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> addMachine(MachineModel machine) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _mockMachines.add(machine);
  }

  @override
  Future<void> updateMachineStatus(String id, String status) async {
    await Future.delayed(const Duration(milliseconds: 100));
  }
}
