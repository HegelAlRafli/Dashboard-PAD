import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dashboard_pad/features/operational/domain/use_cases/get_activity_detail_use_case.dart';
import 'package:dashboard_pad/features/operational/presentation/bloc/activity_detail_event_state.dart';

class ActivityDetailBloc
    extends Bloc<ActivityDetailEvent, ActivityDetailState> {
  ActivityDetailBloc({
    required GetActivityDetailUseCase getActivityDetailUseCase,
  })  : _getActivityDetail = getActivityDetailUseCase,
        super(const ActivityDetailInitial()) {
    on<ActivityDetailFetchRequested>(_onFetch);
  }

  final GetActivityDetailUseCase _getActivityDetail;

  Future<void> _onFetch(
    ActivityDetailFetchRequested event,
    Emitter<ActivityDetailState> emit,
  ) async {
    emit(const ActivityDetailLoading());
    try {
      final detail = await _getActivityDetail(event.id);
      if (detail != null) {
        emit(ActivityDetailLoaded(detail));
      } else {
        emit(const ActivityDetailFailure('Aktivitas tidak ditemukan'));
      }
    } catch (e) {
      emit(ActivityDetailFailure(e.toString()));
    }
  }
}
