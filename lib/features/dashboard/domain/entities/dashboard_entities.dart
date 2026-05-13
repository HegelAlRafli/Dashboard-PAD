// Domain entities – Dashboard PAD
// Digunakan oleh seluruh lapisan Presentation.
import 'package:dashboard_pad/features/dashboard/domain/entities/district_entity.dart';

// ── Status enum (untuk progressive loading) ──────────────────────────────────

enum FetchStatus { initial, loading, success, failure }

// ── Summary ───────────────────────────────────────────────────────────────────

class DashboardSummaryEntity {
  const DashboardSummaryEntity({
    required this.totalPendapatan,
    required this.capaianPersen,
    required this.wpBelumBayar,
  });

  /// Jumlah `pbbYgHarusDibayarSppt` dari seluruh rows yang sudah dibayar.
  final double totalPendapatan;

  /// (totalPendapatan / TARGET_APBD) * 100
  final double capaianPersen;

  /// Field `total` dari response WP belum bayar (statusPembayaran: "0").
  final int wpBelumBayar;
}

// ── Monthly Chart ─────────────────────────────────────────────────────────────

class MonthlyRevenueEntity {
  const MonthlyRevenueEntity({
    required this.month,
    required this.revenue,
    required this.target,
  });
  final String month;  // contoh: 'Jan'
  final double revenue;
  final double target;
}

// ── District Performance (dashboard mini-list) ─────────────────────────────────
// DistrictStatus diimpor dari district_entity.dart untuk menghindari konflik.

class DistrictPerformanceEntity {
  const DistrictPerformanceEntity({
    required this.kdKecamatan,
    required this.name,
    required this.collected,
    required this.target,
    required this.percentage,
    required this.status,
  });

  final String kdKecamatan;
  final String name;
  final double collected;
  final double target;
  final int percentage;   // (collected / target * 100).round()
  final DistrictStatus status;
}

// ── Kecamatan (dari API wilayah) ──────────────────────────────────────────────

class KecamatanEntity {
  const KecamatanEntity({
    required this.kdDati2,
    required this.kdKecamatan,
    required this.nmKecamatan,
  });
  final String kdDati2;
  final String kdKecamatan;
  final String nmKecamatan;
}

// ── Kelurahan (dari API wilayah) ──────────────────────────────────────────────────

class KelurahanEntity {
  const KelurahanEntity({
    required this.kdDati2,
    required this.kdKecamatan,
    required this.kdKelurahan,
    required this.nmKelurahan,
  });
  final String kdDati2;
  final String kdKecamatan;
  final String kdKelurahan;
  final String nmKelurahan;
}
