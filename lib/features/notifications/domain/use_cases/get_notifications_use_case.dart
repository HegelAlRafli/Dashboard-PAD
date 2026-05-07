import 'package:dashboard_pad/features/notifications/domain/entities/notification_entity.dart';
import 'package:dashboard_pad/features/notifications/domain/repositories/notification_repository.dart';

class GetNotificationsUseCase {
  const GetNotificationsUseCase(this._repository);
  final NotificationRepository _repository;

  Future<List<NotificationEntity>> call() => _repository.getNotifications();
}
