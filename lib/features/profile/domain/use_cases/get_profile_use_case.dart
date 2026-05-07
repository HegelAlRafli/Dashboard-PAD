import 'package:dashboard_pad/features/profile/domain/entities/profile_entity.dart';
import 'package:dashboard_pad/features/profile/domain/repositories/profile_repository.dart';

class GetProfileUseCase {
  const GetProfileUseCase(this._repository);
  final ProfileRepository _repository;

  Future<ProfileEntity> call() => _repository.getProfile();
}
