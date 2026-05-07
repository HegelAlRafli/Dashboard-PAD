import 'package:equatable/equatable.dart';
import 'package:dashboard_pad/features/notifications/domain/entities/notification_entity.dart';

// ── Events ────────────────────────────────────────────────────────────────────

abstract class NotificationEvent extends Equatable {
  const NotificationEvent();
  @override
  List<Object?> get props => [];
}

class NotificationFetchRequested extends NotificationEvent {
  const NotificationFetchRequested();
}

// ── States ────────────────────────────────────────────────────────────────────

class NotificationState extends Equatable {
  const NotificationState({
    this.notifications = const [],
    this.isLoading = false,
    this.error,
  });

  final List<NotificationEntity> notifications;
  final bool isLoading;
  final String? error;

  NotificationState copyWith({
    List<NotificationEntity>? notifications,
    bool? isLoading,
    String? error,
  }) {
    return NotificationState(
      notifications: notifications ?? this.notifications,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [notifications, isLoading, error];
}
