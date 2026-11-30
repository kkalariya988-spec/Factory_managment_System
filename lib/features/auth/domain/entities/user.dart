class User {
  final String id;
  final String name;
  final String email;
  final String role;
  final String? employeeId;
  final String? department;
  final String? phone;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.employeeId,
    this.department,
    this.phone,
  });
}
