import 'package:dashboard_pad/features/operational/domain/entities/activity_entity.dart';

abstract interface class OperationalRepository {
  Future<List<ActivityEntity>> getActivities();
}
