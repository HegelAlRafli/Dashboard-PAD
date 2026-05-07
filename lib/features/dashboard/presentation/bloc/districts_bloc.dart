import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dashboard_pad/features/dashboard/domain/entities/district_entity.dart';
import 'package:dashboard_pad/features/dashboard/domain/use_cases/get_districts_use_case.dart';
import 'districts_event_state.dart';

class DistrictsBloc extends Bloc<DistrictsEvent, DistrictsState> {
  DistrictsBloc({required GetDistrictsUseCase getDistrictsUseCase})
      : _getDistricts = getDistrictsUseCase,
        super(const DistrictsState()) {
    on<DistrictsFetchRequested>(_onFetch);
    on<DistrictsSearchChanged>(_onSearch);
    on<DistrictsFilterChanged>(_onFilter);
  }

  final GetDistrictsUseCase _getDistricts;

  Future<void> _onFetch(
    DistrictsFetchRequested event,
    Emitter<DistrictsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      final list = await _getDistricts();
      emit(state.copyWith(
        allDistricts: list,
        filtered: list,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  void _onSearch(DistrictsSearchChanged event, Emitter<DistrictsState> emit) {
    emit(state.copyWith(
      searchQuery: event.query,
      filtered: _applyFilters(state.allDistricts, event.query, state.selectedFilter),
    ));
  }

  void _onFilter(DistrictsFilterChanged event, Emitter<DistrictsState> emit) {
    emit(state.copyWith(
      selectedFilter: event.filter,
      filtered: _applyFilters(state.allDistricts, state.searchQuery, event.filter),
    ));
  }

  List<DistrictEntity> _applyFilters(
    List<DistrictEntity> all,
    String query,
    String filter,
  ) {
    return all.where((d) {
      final matchesSearch = d.name.toLowerCase().contains(query.toLowerCase());
      final matchesFilter = filter == 'all' ||
          d.status.name == filter; // e.g. 'excellent' == DistrictStatus.excellent.name
      return matchesSearch && matchesFilter;
    }).toList();
  }
}
