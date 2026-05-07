import 'package:equatable/equatable.dart';
import 'package:dashboard_pad/features/operational/domain/entities/activity_entity.dart';

// ── Events ────────────────────────────────────────────────────────────────────

abstract class OperationalEvent extends Equatable {
  const OperationalEvent();
  @override
  List<Object?> get props => [];
}

class OperationalFetchRequested extends OperationalEvent {
  const OperationalFetchRequested();
}

class OperationalSearchQueryChanged extends OperationalEvent {
  const OperationalSearchQueryChanged(this.query);
  final String query;
  @override
  List<Object?> get props => [query];
}

class OperationalFilterChanged extends OperationalEvent {
  const OperationalFilterChanged(this.filter);
  final String filter; // 'all' or 'recent'
  @override
  List<Object?> get props => [filter];
}

// ── States ────────────────────────────────────────────────────────────────────

class OperationalState extends Equatable {
  const OperationalState({
    this.allActivities = const [],
    this.filteredActivities = const [],
    this.searchQuery = '',
    this.selectedFilter = 'all',
    this.isLoading = false,
    this.error,
  });

  final List<ActivityEntity> allActivities;
  final List<ActivityEntity> filteredActivities;
  final String searchQuery;
  final String selectedFilter;
  final bool isLoading;
  final String? error;

  OperationalState copyWith({
    List<ActivityEntity>? allActivities,
    List<ActivityEntity>? filteredActivities,
    String? searchQuery,
    String? selectedFilter,
    bool? isLoading,
    String? error,
  }) {
    return OperationalState(
      allActivities: allActivities ?? this.allActivities,
      filteredActivities: filteredActivities ?? this.filteredActivities,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [
        allActivities,
        filteredActivities,
        searchQuery,
        selectedFilter,
        isLoading,
        error,
      ];
}
