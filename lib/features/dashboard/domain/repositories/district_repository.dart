import '../entities/district_entity.dart';

abstract interface class DistrictRepository {
  Future<List<DistrictEntity>> getDistricts();
}
