import '../entities/district_detail_entity.dart';

abstract interface class DistrictDetailRepository {
  Future<DistrictDetailEntity?> getDistrictDetail(int id);
}
