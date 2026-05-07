import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dashboard_pad/features/notifications/domain/use_cases/get_notifications_use_case.dart';
import 'package:dashboard_pad/features/notifications/presentation/bloc/notification_event_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  NotificationBloc({
    required GetNotificationsUseCase getNotificationsUseCase,
  })  : _getNotifications = getNotificationsUseCase,
        super(const NotificationState()) {
    on<NotificationFetchRequested>(_onFetch);
  }

  final GetNotificationsUseCase _getNotifications;

  Future<void> _onFetch(
    NotificationFetchRequested event,
    Emitter<NotificationState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final data = await _getNotifications();
      emit(state.copyWith(isLoading: false, notifications: data));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
