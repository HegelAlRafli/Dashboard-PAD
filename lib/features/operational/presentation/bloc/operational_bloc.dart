import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dashboard_pad/features/operational/domain/entities/activity_entity.dart';
import 'package:dashboard_pad/features/operational/domain/use_cases/get_activities_use_case.dart';
import 'package:dashboard_pad/features/operational/presentation/bloc/operational_event_state.dart';

class OperationalBloc extends Bloc<OperationalEvent, OperationalState> {
  OperationalBloc({
    required GetActivitiesUseCase getActivitiesUseCase,
  })  : _getActivities = getActivitiesUseCase,
        super(const OperationalState()) {
    on<OperationalFetchRequested>(_onFetch);
    on<OperationalSearchQueryChanged>(_onSearch);
    on<OperationalFilterChanged>(_onFilter);
  }

  final GetActivitiesUseCase _getActivities;

  Future<void> _onFetch(
    OperationalFetchRequested event,
    Emitter<OperationalState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final activities = await _getActivities();
      emit(state.copyWith(
        isLoading: false,
        allActivities: activities,
        filteredActivities: _filterActivities(
          activities: activities,
          query: state.searchQuery,
          filter: state.selectedFilter,
        ),
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  void _onSearch(
    OperationalSearchQueryChanged event,
    Emitter<OperationalState> emit,
  ) {
    emit(state.copyWith(
      searchQuery: event.query,
      filteredActivities: _filterActivities(
        activities: state.allActivities,
        query: event.query,
        filter: state.selectedFilter,
      ),
    ));
  }

  void _onFilter(
    OperationalFilterChanged event,
    Emitter<OperationalState> emit,
  ) {
    emit(state.copyWith(
      selectedFilter: event.filter,
      filteredActivities: _filterActivities(
        activities: state.allActivities,
        query: state.searchQuery,
        filter: event.filter,
      ),
    ));
  }

  List<ActivityEntity> _filterActivities({
    required List<ActivityEntity> activities,
    required String query,
    required String filter,
  }) {
    final lowerQuery = query.toLowerCase();
    return activities.where((activity) {
      final matchesSearch =
          activity.user.toLowerCase().contains(lowerQuery) ||
          activity.action.toLowerCase().contains(lowerQuery);
      final matchesFilter = filter == 'all' || activity.id <= 3;
      return matchesSearch && matchesFilter;
    }).toList();
  }
}
