import '../entities/machine.dart';

abstract class MachineRepository {
  Future<List<Machine>> getMachines();
  Future<Machine?> getMachineById(String id);
  Future<void> addMachine(Machine machine);
  Future<void> updateMachineStatus(String id, String status);
}
