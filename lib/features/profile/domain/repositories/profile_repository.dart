import 'package:dashboard_pad/features/profile/domain/entities/profile_entity.dart';

abstract interface class ProfileRepository {
  Future<ProfileEntity> getProfile();
}
