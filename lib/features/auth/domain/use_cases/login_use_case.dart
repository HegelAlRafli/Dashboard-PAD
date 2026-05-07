import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

/// Use-case: Login
///
/// Saat ini menggunakan validasi lokal (demo credentials).
/// Ganti implementasi [AuthRepository] ketika API tersedia.
class LoginUseCase {
  const LoginUseCase(this._repository);

  final AuthRepository _repository;

  Future<UserEntity?> call(String username, String password) =>
      _repository.login(username, password);
}
