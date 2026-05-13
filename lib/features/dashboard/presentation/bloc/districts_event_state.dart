import 'package:equatable/equatable.dart';
import 'package:dashboard_pad/features/dashboard/domain/entities/dashboard_entities.dart';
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
    this.status = FetchStatus.initial,
    this.allDistricts = const [],
    this.filtered = const [],
    this.searchQuery = '',
    this.selectedFilter = 'all',
    this.totalKecamatan = 0,
    this.aboveTargetCount = 0,
    this.belowTargetCount = 0,
    this.error,
  });

  final FetchStatus status;
  final List<DistrictEntity> allDistricts;
  final List<DistrictEntity> filtered;
  final String searchQuery;
  final String selectedFilter;

  // Stats dihitung saat data di-load
  final int totalKecamatan;
  final int aboveTargetCount;
  final int belowTargetCount;

  final String? error;

  bool get isLoading => status == FetchStatus.loading;

  DistrictsState copyWith({
    FetchStatus? status,
    List<DistrictEntity>? allDistricts,
    List<DistrictEntity>? filtered,
    String? searchQuery,
    String? selectedFilter,
    int? totalKecamatan,
    int? aboveTargetCount,
    int? belowTargetCount,
    String? error,
  }) {
    return DistrictsState(
      status:           status           ?? this.status,
      allDistricts:     allDistricts     ?? this.allDistricts,
      filtered:         filtered         ?? this.filtered,
      searchQuery:      searchQuery      ?? this.searchQuery,
      selectedFilter:   selectedFilter   ?? this.selectedFilter,
      totalKecamatan:   totalKecamatan   ?? this.totalKecamatan,
      aboveTargetCount: aboveTargetCount ?? this.aboveTargetCount,
      belowTargetCount: belowTargetCount ?? this.belowTargetCount,
      error:            error            ?? this.error,
    );
  }

  @override
  List<Object?> get props => [
    status, allDistricts, filtered, searchQuery, selectedFilter,
    totalKecamatan, aboveTargetCount, belowTargetCount, error,
  ];
}
