import 'package:equatable/equatable.dart';
import 'package:dashboard_pad/features/dashboard/domain/entities/dashboard_entities.dart';

// ── Events ────────────────────────────────────────────────────────────────────

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();
  @override
  List<Object?> get props => [];
}

class DashboardFetchRequested extends DashboardEvent {
  const DashboardFetchRequested({this.thnPajak = 2025});
  final int thnPajak;
  @override
  List<Object?> get props => [thnPajak];
}

class DashboardRefreshRequested extends DashboardEvent {
  const DashboardRefreshRequested({this.thnPajak = 2025});
  final int thnPajak;
  @override
  List<Object?> get props => [thnPajak];
}

// ── State ─────────────────────────────────────────────────────────────────────

class DashboardState extends Equatable {
  const DashboardState({
    this.summaryStatus = FetchStatus.initial,
    this.chartStatus = FetchStatus.initial,
    this.districtStatus = FetchStatus.initial,
    this.summary,
    this.chartData = const [],
    this.districts = const [],
    this.summaryError,
    this.chartError,
    this.districtError,
  });

  // Status loading independen untuk tiap bagian UI
  final FetchStatus summaryStatus;
  final FetchStatus chartStatus;
  final FetchStatus districtStatus;

  // Data
  final DashboardSummaryEntity? summary;
  final List<MonthlyRevenueEntity> chartData;
  final List<DistrictPerformanceEntity> districts;

  // Error messages
  final String? summaryError;
  final String? chartError;
  final String? districtError;

  DashboardState copyWith({
    FetchStatus? summaryStatus,
    FetchStatus? chartStatus,
    FetchStatus? districtStatus,
    DashboardSummaryEntity? summary,
    List<MonthlyRevenueEntity>? chartData,
    List<DistrictPerformanceEntity>? districts,
    String? summaryError,
    String? chartError,
    String? districtError,
  }) {
    return DashboardState(
      summaryStatus: summaryStatus ?? this.summaryStatus,
      chartStatus: chartStatus ?? this.chartStatus,
      districtStatus: districtStatus ?? this.districtStatus,
      summary: summary ?? this.summary,
      chartData: chartData ?? this.chartData,
      districts: districts ?? this.districts,
      summaryError: summaryError ?? this.summaryError,
      chartError: chartError ?? this.chartError,
      districtError: districtError ?? this.districtError,
    );
  }

  @override
  List<Object?> get props => [
        summaryStatus,
        chartStatus,
        districtStatus,
        summary,
        chartData,
        districts,
        summaryError,
        chartError,
        districtError,
      ];
}
