import '../entities/district_detail_entity.dart';
import '../repositories/district_detail_repository.dart';

class GetDistrictDetailUseCase {
  const GetDistrictDetailUseCase(this._repository);
  final DistrictDetailRepository _repository;

  Future<DistrictDetailEntity?> call(int id) => _repository.getDistrictDetail(id);
}
