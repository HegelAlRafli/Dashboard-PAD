import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dashboard_pad/features/dashboard/domain/entities/dashboard_entities.dart';
import 'package:dashboard_pad/features/dashboard/domain/use_cases/get_dashboard_use_cases.dart';
import 'package:dashboard_pad/features/dashboard/presentation/bloc/dashboard_event_state.dart';
import 'package:dashboard_pad/core/services/notification_service.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc({
    required GetDashboardSummaryUseCase getSummary,
    required GetDashboardChartUseCase getChart,
    required GetDistrictPerformanceUseCase getDistricts,
  }) : _getSummary = getSummary,
       _getChart = getChart,
       _getDistricts = getDistricts,
       super(const DashboardState()) {
    on<DashboardFetchRequested>(_onFetch);
    on<DashboardRefreshRequested>(_onRefresh);
  }

  final GetDashboardSummaryUseCase _getSummary;
  final GetDashboardChartUseCase _getChart;
  final GetDistrictPerformanceUseCase _getDistricts;

  /// Flag agar alert hanya muncul 1 kali per sesi (reset saat refresh manual).
  bool _hasShownAlert = false;

  /// Hanya fetch sekali (skip jika sudah success)
  Future<void> _onFetch(
    DashboardFetchRequested event,
    Emitter<DashboardState> emit,
  ) async {
    if (state.summaryStatus == FetchStatus.success &&
        state.chartStatus == FetchStatus.success &&
        state.districtStatus == FetchStatus.success) {
      return;
    }

    await _loadAll(emit, thnPajak: event.thnPajak);
  }

  /// Selalu fetch ulang (refresh) — reset flag alert agar bisa muncul lagi.
  Future<void> _onRefresh(
    DashboardRefreshRequested event,
    Emitter<DashboardState> emit,
  ) async {
    _hasShownAlert = false;
    await _loadAll(emit, thnPajak: event.thnPajak);
  }

  /// Progressive loading: tiap bagian UI di-emit segera setelah selesai.
  Future<void> _loadAll(
    Emitter<DashboardState> emit, {
    required int thnPajak,
  }) async {
    // Set semua bagian ke loading
    emit(
      state.copyWith(
        summaryStatus: FetchStatus.loading,
        chartStatus: FetchStatus.loading,
        districtStatus: FetchStatus.loading,
      ),
    );

    // ── 1. Summary (termasuk WP belum bayar — keduanya dipanggil di use case) ──
    try {
      final summary = await _getSummary(thnPajak: thnPajak);
      emit(
        state.copyWith(summaryStatus: FetchStatus.success, summary: summary),
      );

      // ── Alert kepatuhan: hanya 1× per sesi, threshold < 85% ───────────────
      if (!_hasShownAlert && summary.capaianPersen < 85) {
        _hasShownAlert = true;
        NotificationService().showComplianceAlert(
          percentage: summary.capaianPersen.round(),
          collected: summary.totalPendapatan,
          target: DashboardConstants.targetApbdTahunan,
        );
      }
    } catch (e) {
      emit(
        state.copyWith(
          summaryStatus: FetchStatus.failure,
          summaryError: e.toString(),
        ),
      );
    }

    // ── 2. Chart (berbagi cache rows SPPT dari repo sehingga tidak re-fetch) ──
    try {
      final chart = await _getChart(thnPajak: thnPajak);
      emit(state.copyWith(chartStatus: FetchStatus.success, chartData: chart));
    } catch (e) {
      emit(
        state.copyWith(
          chartStatus: FetchStatus.failure,
          chartError: e.toString(),
        ),
      );
    }

    // ── 3. District performance (juga berbagi cache + fetch kecamatan) ──────
    try {
      final districts = await _getDistricts(
        thnPajak: thnPajak,
        kdDati2List: ['71', '72'], // Denpasar & Badung (Kuta)
      );
      emit(
        state.copyWith(
          districtStatus: FetchStatus.success,
          districts: districts,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          districtStatus: FetchStatus.failure,
          districtError: e.toString(),
        ),
      );
    }
  }
}
