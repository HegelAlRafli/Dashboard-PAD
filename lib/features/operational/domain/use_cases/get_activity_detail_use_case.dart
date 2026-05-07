import 'package:dashboard_pad/features/operational/domain/entities/activity_detail_entity.dart';
import 'package:dashboard_pad/features/operational/domain/repositories/activity_detail_repository.dart';

class GetActivityDetailUseCase {
  const GetActivityDetailUseCase(this._repository);
  final ActivityDetailRepository _repository;

  Future<ActivityDetailEntity?> call(int id) => _repository.getActivityDetail(id);
}
