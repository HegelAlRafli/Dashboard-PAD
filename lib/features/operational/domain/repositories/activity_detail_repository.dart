import 'package:dashboard_pad/features/operational/domain/entities/activity_detail_entity.dart';

abstract interface class ActivityDetailRepository {
  Future<ActivityDetailEntity?> getActivityDetail(int id);
}
