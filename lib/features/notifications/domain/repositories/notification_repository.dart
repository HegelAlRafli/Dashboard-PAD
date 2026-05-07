import 'package:dashboard_pad/features/notifications/domain/entities/notification_entity.dart';

abstract interface class NotificationRepository {
  Future<List<NotificationEntity>> getNotifications();
}
