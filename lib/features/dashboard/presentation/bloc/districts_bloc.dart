import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dashboard_pad/features/dashboard/domain/entities/dashboard_entities.dart';
import 'package:dashboard_pad/features/dashboard/domain/entities/district_entity.dart';
import 'package:dashboard_pad/features/dashboard/domain/use_cases/get_districts_from_api_use_case.dart';
import 'districts_event_state.dart';

class DistrictsBloc extends Bloc<DistrictsEvent, DistrictsState> {
  DistrictsBloc({required GetDistrictsFromApiUseCase getDistrictsUseCase})
      : _getDistricts = getDistrictsUseCase,
        super(const DistrictsState()) {
    on<DistrictsFetchRequested>(_onFetch);
    on<DistrictsSearchChanged>(_onSearch);
    on<DistrictsFilterChanged>(_onFilter);
  }

  final GetDistrictsFromApiUseCase _getDistricts;

  Future<void> _onFetch(
    DistrictsFetchRequested event,
    Emitter<DistrictsState> emit,
  ) async {
    emit(state.copyWith(status: FetchStatus.loading));
    try {
      final list = await _getDistricts(
        thnPajak: 2025,
        kdDati2List: ['71', '72'],
      );
      emit(state.copyWith(
        status: FetchStatus.success,
        allDistricts: list,
        filtered: list,
        totalKecamatan: list.length,
        aboveTargetCount: list.where((d) => d.percentage >= 100).length,
        belowTargetCount: list.where((d) => d.percentage < 100).length,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: FetchStatus.failure,
        error: e.toString(),
      ));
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
      final matchesFilter = filter == 'all' || d.status.name == filter;
      return matchesSearch && matchesFilter;
    }).toList();
  }
}
