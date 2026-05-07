import '../entities/user_entity.dart';

/// Abstract repository — implementasi ada di layer data.
abstract interface class AuthRepository {
  /// Mengembalikan [UserEntity] jika kredensial valid,
  /// atau [null] jika gagal.
  Future<UserEntity?> login(String username, String password);
}
