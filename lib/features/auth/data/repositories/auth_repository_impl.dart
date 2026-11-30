import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  User? _currentUser;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<User> loginWithEmail(String email, String password) async {
    final user = await remoteDataSource.loginWithEmail(email, password);
    _currentUser = user;
    return user;
  }

  @override
  Future<User> loginWithEmployeeId(String employeeId, String password) async {
    final user = await remoteDataSource.loginWithEmployeeId(employeeId, password);
    _currentUser = user;
    return user;
  }

  @override
  Future<User> createAccount({
    required String name,
    required String email,
    required String password,
    required String department,
    required String role,
    String? employeeId,
    String? phone,
  }) async {
    final user = await remoteDataSource.createAccount(
      name: name,
      email: email,
      password: password,
      department: department,
      role: role,
      employeeId: employeeId,
      phone: phone,
    );
    _currentUser = user;
    return user;
  }

  @override
  Future<void> sendOtp(String email) async {
    await remoteDataSource.sendOtp(email);
  }

  @override
  Future<bool> verifyOtp(String email, String otp) async {
    return remoteDataSource.verifyOtp(email, otp);
  }

  @override
  Future<void> resetPassword(String email, String newPassword) async {
    await remoteDataSource.resetPassword(email, newPassword);
  }

  @override
  Future<void> logout() async {
    await remoteDataSource.logout();
    _currentUser = null;
  }

  @override
  Future<User?> getCurrentUser() async {
    return _currentUser;
  }
}
