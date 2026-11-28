import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> loginWithEmail(String email, String password);
  Future<UserModel> loginWithEmployeeId(String employeeId, String password);
  Future<UserModel> createAccount({
    required String name,
    required String email,
    required String password,
    required String department,
    required String role,
  });
  Future<void> sendOtp(String email);
  Future<bool> verifyOtp(String email, String otp);
  Future<void> resetPassword(String email, String newPassword);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<UserModel> loginWithEmail(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return UserModel(
      id: 'USR-001',
      name: 'Khushi Kalariya',
      email: email,
      role: 'Production Supervisor',
      department: 'Manufacturing',
    );
  }

  @override
  Future<UserModel> loginWithEmployeeId(String employeeId, String password) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return UserModel(
      id: 'USR-002',
      name: 'Employee $employeeId',
      email: 'employee@factory.com',
      role: 'Operator',
      employeeId: employeeId,
      department: 'Assembly',
    );
  }

  @override
  Future<UserModel> createAccount({
    required String name,
    required String email,
    required String password,
    required String department,
    required String role,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return UserModel(
      id: 'USR-003',
      name: name,
      email: email,
      role: role,
      department: department,
    );
  }

  @override
  Future<void> sendOtp(String email) async {
    await Future.delayed(const Duration(milliseconds: 200));
  }

  @override
  Future<bool> verifyOtp(String email, String otp) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return otp.length == 6;
  }

  @override
  Future<void> resetPassword(String email, String newPassword) async {
    await Future.delayed(const Duration(milliseconds: 300));
  }
}
