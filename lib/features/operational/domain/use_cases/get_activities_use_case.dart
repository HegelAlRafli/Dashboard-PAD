import 'package:dashboard_pad/features/operational/domain/entities/activity_entity.dart';
import 'package:dashboard_pad/features/operational/domain/repositories/operational_repository.dart';

class GetActivitiesUseCase {
  const GetActivitiesUseCase(this._repository);
  final OperationalRepository _repository;

  Future<List<ActivityEntity>> call() => _repository.getActivities();
}
