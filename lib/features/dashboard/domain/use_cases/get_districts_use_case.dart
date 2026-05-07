import '../entities/district_entity.dart';
import '../repositories/district_repository.dart';

class GetDistrictsUseCase {
  const GetDistrictsUseCase(this._repository);
  final DistrictRepository _repository;

  Future<List<DistrictEntity>> call() => _repository.getDistricts();
}
