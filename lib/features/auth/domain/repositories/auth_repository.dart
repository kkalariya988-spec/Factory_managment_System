import '../entities/user.dart';

abstract class AuthRepository {
  Future<User> loginWithEmail(String email, String password);
  Future<User> loginWithEmployeeId(String employeeId, String password);
  Future<User> createAccount({
    required String name,
    required String email,
    required String password,
    required String department,
    required String role,
    String? employeeId,
    String? phone,
  });
  Future<void> sendOtp(String email);
  Future<bool> verifyOtp(String email, String otp);
  Future<void> resetPassword(String email, String newPassword);
  Future<void> logout();
  Future<User?> getCurrentUser();
}
