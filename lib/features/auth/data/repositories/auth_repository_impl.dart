import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';

/// Implementasi sementara menggunakan kredensial demo lokal.
/// Akan diganti dengan HTTP data source saat API tersedia.
class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl();

  // Demo credentials — hapus/ganti saat koneksi ke API nyata.
  static const _demoUsername = 'admin';
  static const _demoPassword = 'admin123';

  @override
  Future<UserEntity?> login(String username, String password) async {
    // Simulasi network delay
    await Future.delayed(const Duration(milliseconds: 400));

    if (username == _demoUsername && password == _demoPassword) {
      return const UserEntity(username: _demoUsername, role: 'admin');
    }
    return null;
  }
}
