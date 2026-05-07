import 'package:dashboard_pad/features/profile/domain/entities/profile_entity.dart';
import 'package:dashboard_pad/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl();

  @override
  Future<ProfileEntity> getProfile() async {
    // Simulasi delay jaringan
    await Future.delayed(const Duration(milliseconds: 300));
    
    return const ProfileEntity(
      id: '1',
      name: 'Dr. Prasetyono',
      title: 'Kepala Bapenda',
      email: 'prasetyono@bapenda.go.id',
      employeeId: '198503142023011001',
      status: 'Active',
      initials: 'DP',
    );
  }
}
