import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class FirebaseSeedService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Call this method once to populate the database with complete factory data
  static Future<void> seedDatabase({bool force = false}) async {
    try {
      final statusDoc = await _firestore.collection('_system').doc('seed_status').get();
      if (statusDoc.exists && !force) {
        debugPrint('Firestore database has already been seeded.');
        return;
      }

      debugPrint('Starting Firebase Firestore database seeding...');

      final batch = _firestore.batch();

      // 1. MACHINES COLLECTION
      final machines = [
        {
          'id': 'M-001',
          'name': 'CNC Milling Machine 01',
          'code': 'CNC-M01',
          'type': 'Milling',
          'status': 'Running',
          'efficiency': 92.4,
          'location': 'Section A - Bay 3',
          'operator': 'Rajesh Sharma',
          'temperature': 68.5,
          'rpm': 3200,
          'last_serviced': DateTime.now().subtract(const Duration(days: 12)).toIso8601String(),
          'created_at': FieldValue.serverTimestamp(),
        },
        {
          'id': 'M-002',
          'name': 'Hydraulic Press 04',
          'code': 'HYD-P04',
          'type': 'Press',
          'status': 'Idle',
          'efficiency': 81.0,
          'location': 'Section B - Bay 1',
          'operator': 'Amit Patel',
          'temperature': 45.2,
          'rpm': 0,
          'last_serviced': DateTime.now().subtract(const Duration(days: 45)).toIso8601String(),
          'created_at': FieldValue.serverTimestamp(),
        },
        {
          'id': 'M-003',
          'name': 'Laser Cutting Unit 02',
          'code': 'LSR-C02',
          'type': 'Cutting',
          'status': 'Running',
          'efficiency': 96.8,
          'location': 'Section A - Bay 5',
          'operator': 'Vikram Mehta',
          'temperature': 74.0,
          'rpm': 4500,
          'last_serviced': DateTime.now().subtract(const Duration(days: 5)).toIso8601String(),
          'created_at': FieldValue.serverTimestamp(),
        },
        {
          'id': 'M-004',
          'name': 'CNC Lathe Machine 03',
          'code': 'CNC-L03',
          'type': 'Lathe',
          'status': 'Maintenance',
          'efficiency': 45.2,
          'location': 'Section C - Bay 2',
          'operator': 'Suresh Verma',
          'temperature': 88.6,
          'rpm': 0,
          'last_serviced': DateTime.now().subtract(const Duration(days: 2)).toIso8601String(),
          'created_at': FieldValue.serverTimestamp(),
        },
      ];

      for (var m in machines) {
        batch.set(_firestore.collection('machines').doc(m['id'] as String), m);
      }

      // 2. MATERIALS / INVENTORY COLLECTION
      final materials = [
        {
          'id': 'MAT-001',
          'name': 'Aluminum Alloy 6061 Bar',
          'code': 'AL-6061',
          'category': 'Raw Metal',
          'quantity': 450,
          'unit': 'kg',
          'min_stock_level': 100,
          'supplier': 'Apex Steel & Alloys',
          'unit_price': 320.50,
          'location': 'Warehouse 1 - Rack A4',
          'updated_at': FieldValue.serverTimestamp(),
        },
        {
          'id': 'MAT-002',
          'name': 'Carbon Steel Round Bar 25mm',
          'code': 'CS-25MM',
          'category': 'Raw Metal',
          'quantity': 85, // Low stock trigger
          'unit': 'kg',
          'min_stock_level': 150,
          'supplier': 'Tata Steel Ltd',
          'unit_price': 185.00,
          'location': 'Warehouse 1 - Rack B2',
          'updated_at': FieldValue.serverTimestamp(),
        },
        {
          'id': 'MAT-003',
          'name': 'Industrial Synthetic Coolant',
          'code': 'COOL-SYN',
          'category': 'Consumables',
          'quantity': 620,
          'unit': 'liters',
          'min_stock_level': 200,
          'supplier': 'Castrol Industrial',
          'unit_price': 240.00,
          'location': 'Fluid Storage Drum Bay',
          'updated_at': FieldValue.serverTimestamp(),
        },
        {
          'id': 'MAT-004',
          'name': 'Carbide CNC End Mill Cutters 10mm',
          'code': 'TOOL-EM10',
          'category': 'Tooling',
          'quantity': 18, // Low stock
          'unit': 'pcs',
          'min_stock_level': 25,
          'supplier': 'Sandvik Coromant',
          'unit_price': 1450.00,
          'location': 'Tool Crib Locker 3',
          'updated_at': FieldValue.serverTimestamp(),
        },
      ];

      for (var mat in materials) {
        batch.set(_firestore.collection('materials').doc(mat['id'] as String), mat);
      }

      // 3. CNC PLANS / JOBS COLLECTION
      final cncPlans = [
        {
          'id': 'PLAN-001',
          'plan_code': 'Plan - 001',
          'machine_id': 'M-001',
          'machine_name': 'CNC Milling Machine 01',
          'job_name': 'Gear Housing 120mm',
          'target_quantity': 250,
          'completed_quantity': 180,
          'status': 'In Progress',
          'priority': 'High',
          'operator': 'Rajesh Sharma',
          'start_time': DateTime.now().subtract(const Duration(hours: 4)).toIso8601String(),
          'expected_finish': DateTime.now().add(const Duration(hours: 3)).toIso8601String(),
        },
        {
          'id': 'PLAN-002',
          'plan_code': 'Plan - 012',
          'machine_id': 'M-003',
          'machine_name': 'Laser Cutting Unit 02',
          'job_name': 'Mounting Bracket A',
          'target_quantity': 500,
          'completed_quantity': 500,
          'status': 'Completed',
          'priority': 'Medium',
          'operator': 'Vikram Mehta',
          'start_time': DateTime.now().subtract(const Duration(hours: 8)).toIso8601String(),
          'expected_finish': DateTime.now().subtract(const Duration(hours: 1)).toIso8601String(),
        },
        {
          'id': 'PLAN-003',
          'plan_code': 'Plan - 008',
          'machine_id': 'M-004',
          'machine_name': 'CNC Lathe Machine 03',
          'job_name': 'Drive Shaft - 25mm',
          'target_quantity': 150,
          'completed_quantity': 0,
          'status': 'Pending',
          'priority': 'Urgent',
          'operator': 'Suresh Verma',
          'start_time': null,
          'expected_finish': DateTime.now().add(const Duration(hours: 12)).toIso8601String(),
        },
      ];

      for (var plan in cncPlans) {
        batch.set(_firestore.collection('cnc_plans').doc(plan['id'] as String), plan);
      }

      // 4. ALERTS & NOTIFICATIONS COLLECTION
      final alerts = [
        {
          'id': 'ALT-001',
          'title': 'High Temperature Warning',
          'message': 'CNC Lathe Machine 03 spindle temperature exceeded 85°C.',
          'severity': 'Critical',
          'machine_id': 'M-004',
          'status': 'Active',
          'timestamp': DateTime.now().subtract(const Duration(minutes: 25)).toIso8601String(),
        },
        {
          'id': 'ALT-002',
          'title': 'Low Inventory Stock',
          'message': 'Carbon Steel Round Bar 25mm is below minimum threshold (85 kg remaining).',
          'severity': 'Warning',
          'material_id': 'MAT-002',
          'status': 'Active',
          'timestamp': DateTime.now().subtract(const Duration(hours: 2)).toIso8601String(),
        },
        {
          'id': 'ALT-003',
          'title': 'Scheduled Maintenance Due',
          'message': 'Hydraulic Press 04 service window approaches in 48 hours.',
          'severity': 'Info',
          'machine_id': 'M-002',
          'status': 'Acknowledged',
          'timestamp': DateTime.now().subtract(const Duration(hours: 6)).toIso8601String(),
        },
      ];

      for (var alert in alerts) {
        batch.set(_firestore.collection('alerts').doc(alert['id'] as String), alert);
      }

      // 5. PRODUCTION METRICS SUMMARY (For Dashboard)
      final dashboardSummary = {
        'overall_oee': 88.5,
        'active_machines': 3,
        'idle_machines': 1,
        'down_machines': 0,
        'total_produced_today': 1420,
        'target_today': 1600,
        'quality_rate': 98.2,
        'active_alerts_count': 2,
        'updated_at': FieldValue.serverTimestamp(),
      };
      batch.set(_firestore.collection('factory_metrics').doc('today_summary'), dashboardSummary);

      // 6. USERS / OPERATORS
      final users = [
        {
          'id': 'USR-001',
          'name': 'Khush Dobariya',
          'email': 'khushdobariya003@gmail.com',
          'role': 'Factory Admin / Plant Manager',
          'employeeId': 'EMP-1001',
          'employee_id': 'EMP-1001',
          'department': 'Plant Operations',
          'phone': '+91 9876543210',
          'created_at': FieldValue.serverTimestamp(),
        },
        {
          'id': 'USR-002',
          'name': 'Rajesh Sharma',
          'email': 'rajesh.sharma@factory.local',
          'role': 'CNC Operator',
          'employeeId': 'EMP-2045',
          'employee_id': 'EMP-2045',
          'department': 'Machining Line A',
          'phone': '+91 9876543211',
          'created_at': FieldValue.serverTimestamp(),
        },
      ];

      for (var user in users) {
        batch.set(_firestore.collection('users').doc(user['id'] as String), user);
      }

      // Mark database as seeded
      batch.set(_firestore.collection('_system').doc('seed_status'), {
        'is_seeded': true,
        'seeded_at': FieldValue.serverTimestamp(),
        'version': '1.0.0',
      });

      await batch.commit();
      debugPrint('Successfully seeded Firestore database with factory monitoring test data!');
    } catch (e, stack) {
      debugPrint('Warning: Seeding Firebase database skipped/failed: $e\n$stack');
      // Do not rethrow so application startup does not halt or show black screen
    }
  }
}
