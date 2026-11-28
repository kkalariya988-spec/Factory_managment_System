import 'package:flutter_test/flutter_test.dart';
import 'package:factory_monitering/features/auth/domain/entities/user.dart';
import 'package:factory_monitering/features/auth/data/models/user_model.dart';
import 'package:factory_monitering/features/machines/domain/entities/machine.dart';
import 'package:factory_monitering/features/machines/data/models/machine_model.dart';
import 'package:factory_monitering/features/materials/domain/entities/material_item.dart';
import 'package:factory_monitering/features/materials/data/models/material_model.dart';

void main() {
  group('User Entity & Model', () {
    test('instantiates User correctly', () {
      const user = User(
        id: 'USR-001',
        name: 'Khushi Kalariya',
        email: 'kkalariya988@rku.ac.in',
        role: 'Supervisor',
        department: 'Manufacturing',
      );

      expect(user.id, 'USR-001');
      expect(user.name, 'Khushi Kalariya');
      expect(user.email, 'kkalariya988@rku.ac.in');
      expect(user.role, 'Supervisor');
      expect(user.department, 'Manufacturing');
    });

    test('serializes and deserializes UserModel correctly', () {
      final json = {
        'id': 'USR-101',
        'name': 'Test Operator',
        'email': 'op@factory.com',
        'role': 'Operator',
        'employee_id': 'EMP-55',
        'department': 'Assembly',
      };

      final model = UserModel.fromJson(json);
      expect(model.id, 'USR-101');
      expect(model.employeeId, 'EMP-55');

      final output = model.toJson();
      expect(output['id'], 'USR-101');
      expect(output['employee_id'], 'EMP-55');
    });
  });

  group('Machine Entity & Model', () {
    test('instantiates and parses MachineModel', () {
      final json = {
        'id': 'M-01',
        'name': 'CNC Lathe',
        'code': 'CNC-L01',
        'type': 'Lathe',
        'status': 'Running',
        'efficiency': 94.5,
        'location': 'Bay 2',
      };

      final machine = MachineModel.fromJson(json);
      expect(machine.id, 'M-01');
      expect(machine.name, 'CNC Lathe');
      expect(machine.efficiency, 94.5);
      expect(machine.status, 'Running');

      final serialized = machine.toJson();
      expect(serialized['code'], 'CNC-L01');
    });
  });

  group('Material Entity & Model', () {
    test('computes isLowStock correctly', () {
      const materialLow = MaterialItem(
        id: 'MAT-01',
        name: 'Aluminum Sheet',
        code: 'AL-001',
        category: 'Metal',
        quantity: 15,
        unit: 'sheets',
        minStockLevel: 20,
        supplier: 'MetalCorp',
      );

      const materialGood = MaterialItem(
        id: 'MAT-02',
        name: 'Steel Rod',
        code: 'ST-002',
        category: 'Metal',
        quantity: 50,
        unit: 'rods',
        minStockLevel: 20,
        supplier: 'MetalCorp',
      );

      expect(materialLow.isLowStock, isTrue);
      expect(materialGood.isLowStock, isFalse);
    });

    test('serializes and deserializes MaterialModel', () {
      final json = {
        'id': 'MAT-10',
        'name': 'Coolant Oil',
        'code': 'OIL-10',
        'category': 'Chemicals',
        'quantity': 100,
        'unit': 'liters',
        'min_stock_level': 30,
        'supplier': 'LubeX',
      };

      final model = MaterialModel.fromJson(json);
      expect(model.id, 'MAT-10');
      expect(model.quantity, 100);
      expect(model.minStockLevel, 30);
    });
  });
}
