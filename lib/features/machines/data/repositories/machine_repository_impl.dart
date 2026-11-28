import '../../domain/entities/machine.dart';
import '../../domain/repositories/machine_repository.dart';
import '../datasources/machine_remote_datasource.dart';
import '../models/machine_model.dart';

class MachineRepositoryImpl implements MachineRepository {
  final MachineRemoteDataSource remoteDataSource;

  MachineRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Machine>> getMachines() async {
    return remoteDataSource.getMachines();
  }

  @override
  Future<Machine?> getMachineById(String id) async {
    return remoteDataSource.getMachineById(id);
  }

  @override
  Future<void> addMachine(Machine machine) async {
    final model = MachineModel(
      id: machine.id,
      name: machine.name,
      code: machine.code,
      type: machine.type,
      status: machine.status,
      efficiency: machine.efficiency,
      location: machine.location,
      lastServiced: machine.lastServiced,
    );
    await remoteDataSource.addMachine(model);
  }

  @override
  Future<void> updateMachineStatus(String id, String status) async {
    await remoteDataSource.updateMachineStatus(id, status);
  }
}
