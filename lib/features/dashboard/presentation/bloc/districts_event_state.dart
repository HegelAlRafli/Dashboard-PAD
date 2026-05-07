import 'package:equatable/equatable.dart';
import 'package:dashboard_pad/features/dashboard/domain/entities/district_entity.dart';

// ── Events ────────────────────────────────────────────────────────────────────

abstract class DistrictsEvent extends Equatable {
  const DistrictsEvent();
  @override
  List<Object?> get props => [];
}

class DistrictsFetchRequested extends DistrictsEvent {
  const DistrictsFetchRequested();
}

class DistrictsSearchChanged extends DistrictsEvent {
  const DistrictsSearchChanged(this.query);
  final String query;
  @override
  List<Object?> get props => [query];
}

class DistrictsFilterChanged extends DistrictsEvent {
  const DistrictsFilterChanged(this.filter);
  final String filter; // 'all' | 'excellent' | 'good' | 'warning' | 'poor'
  @override
  List<Object?> get props => [filter];
}

// ── States ────────────────────────────────────────────────────────────────────

class DistrictsState extends Equatable {
  const DistrictsState({
    this.allDistricts = const [],
    this.filtered = const [],
    this.searchQuery = '',
    this.selectedFilter = 'all',
    this.isLoading = false,
    this.error,
  });

  final List<DistrictEntity> allDistricts;
  final List<DistrictEntity> filtered;
  final String searchQuery;
  final String selectedFilter;
  final bool isLoading;
  final String? error;

  DistrictsState copyWith({
    List<DistrictEntity>? allDistricts,
    List<DistrictEntity>? filtered,
    String? searchQuery,
    String? selectedFilter,
    bool? isLoading,
    String? error,
  }) {
    return DistrictsState(
      allDistricts:   allDistricts   ?? this.allDistricts,
      filtered:       filtered       ?? this.filtered,
      searchQuery:    searchQuery    ?? this.searchQuery,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      isLoading:      isLoading      ?? this.isLoading,
      error:          error          ?? this.error,
    );
  }

  @override
  List<Object?> get props =>
      [allDistricts, filtered, searchQuery, selectedFilter, isLoading, error];
}
