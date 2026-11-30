import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.name,
    required super.email,
    required super.role,
    super.employeeId,
    super.department,
    super.phone,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: (json['id'] ?? '') as String,
      name: (json['name'] ?? json['displayName'] ?? '') as String,
      email: (json['email'] ?? '') as String,
      role: (json['role'] ?? 'Operator') as String,
      employeeId: (json['employeeId'] ?? json['employee_id']) as String?,
      department: (json['department'] ?? 'Manufacturing') as String?,
      phone: (json['phone'] ?? json['phoneNumber']) as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role,
      'employee_id': employeeId,
      'employeeId': employeeId,
      'department': department,
      'phone': phone,
    };
  }
}
