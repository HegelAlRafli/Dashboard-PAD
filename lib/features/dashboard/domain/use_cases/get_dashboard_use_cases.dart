import 'package:dashboard_pad/features/dashboard/domain/entities/dashboard_entities.dart';
import 'package:dashboard_pad/features/dashboard/domain/entities/district_entity.dart';
import 'package:dashboard_pad/features/dashboard/domain/repositories/dashboard_repository.dart';

/// Konstanta & helper kalkulasi Dashboard.
abstract final class DashboardConstants {
  /// Target APBD tahunan (dummy).
  /// Total dari semua monthlyTargets di bawah = 1.124.000.000 (1,124 Miliar).
  static const double targetApbdTahunan = 1124000000;

  /// Target per kecamatan (dummy) – diindeks oleh kdKecamatan (atau kombinasi kdDati2-kdKecamatan jika digabung).
  /// Total ketiganya = 1.124.000.000
  static const Map<String, double> targetPerKecamatan = {
    // Jika aplikasi hanya memfilter Dati2 "71" (Denpasar):
    // '010': 624000000, // 624 Juta (Denpasar Selatan)
    // '020': 500000000, // 500 Juta (Denpasar Timur)
    /* CATATAN: Jika kamu mengambil data Dati2 "72" (Kuta) juga,
    key '010' di atas akan bertabrakan dengan Kuta. 
    Saran: Ubah key Map ini menggunakan format "kdDati2_kdKecamatan", contoh:
    '71_010': 500000000, // Denpasar Selatan
    '71_020': 400000000, // Denpasar Timur
    '72_010': 224000000, // Kuta
    */
    '71_010': 500000000, // Denpasar Selatan
    '71_020': 400000000, // Denpasar Timur
    '72_010': 224000000, // Kuta
  };

  /// Default jika kode kecamatan tidak ada di Map atas.
  static const double defaultTargetKecamatan = 150000000; // 150 Jt

  /// Target bulanan dummy (Jan-Des) di kisaran 80 - 100 Jutaan.
  static const List<double> monthlyTargets = [
    90000000, // Jan: 90 Juta
    88000000, // Feb: 88 Juta
    92000000, // Mar: 92 Juta
    85000000, // Apr: 85 Juta
    95000000, // Mei: 95 Juta
    98000000, // Jun: 98 Juta
    91000000, // Jul: 91 Juta
    89000000, // Agu: 89 Juta
    94000000, // Sep: 94 Juta
    97000000, // Okt: 97 Juta
    100000000, // Nov: 100 Juta
    105000000, // Des: 105 Juta
  ];

  static const List<String> monthLabels = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
}

// ── Use Cases ─────────────────────────────────────────────────────────────────

/// Menghitung Summary (totalPendapatan, capaian, wpBelumBayar)
/// dari dua sumber data secara independen.
class GetDashboardSummaryUseCase {
  const GetDashboardSummaryUseCase(this._repo);
  final DashboardRepository _repo;

  Future<DashboardSummaryEntity> call({required int thnPajak}) async {
    final rows = await _repo.getPaidSpptRows(thnPajak);
    final totalPendapatan = rows.fold(
      0.0,
      (sum, r) => sum + r.pbbYgHarusDibayarSppt,
    );
    final capaianPersen =
        (totalPendapatan / DashboardConstants.targetApbdTahunan) * 100;
    final wpBelumBayar = await _repo.getUnpaidWpCount(thnPajak);

    return DashboardSummaryEntity(
      totalPendapatan: totalPendapatan,
      capaianPersen: capaianPersen,
      wpBelumBayar: wpBelumBayar,
    );
  }
}

/// Membuat data chart bulanan dari rows SPPT.
class GetDashboardChartUseCase {
  const GetDashboardChartUseCase(this._repo);
  final DashboardRepository _repo;

  Future<List<MonthlyRevenueEntity>> call({required int thnPajak}) async {
    final rows = await _repo.getPaidSpptRows(thnPajak);

    // Grouping berdasarkan bulan (0-indexed)
    final Map<int, double> monthlyRevenue = {};
    for (final row in rows) {
      final parts = row.tglTerbitSppt.split('-');
      if (parts.length < 2) continue;
      final monthIdx = int.tryParse(parts[1]);
      if (monthIdx == null) continue;
      final idx = monthIdx - 1; // 0-indexed
      monthlyRevenue[idx] =
          (monthlyRevenue[idx] ?? 0) + row.pbbYgHarusDibayarSppt;
    }

    // Tampilkan 6 bulan pertama (Jan-Jun) seperti desain React
    return List.generate(6, (i) {
      return MonthlyRevenueEntity(
        month: DashboardConstants.monthLabels[i],
        revenue: monthlyRevenue[i] ?? 0,
        target: DashboardConstants.monthlyTargets[i],
      );
    });
  }
}

/// Membuat data kinerja per kecamatan dengan menggabungkan SPPT + nama kecamatan.
class GetDistrictPerformanceUseCase {
  const GetDistrictPerformanceUseCase(this._repo);
  final DashboardRepository _repo;

  Future<List<DistrictPerformanceEntity>> call({
    required int thnPajak,
    required List<String> kdDati2List,
  }) async {
    final rows = await _repo.getPaidSpptRows(thnPajak);

    final List<KecamatanEntity> allKecamatan = [];
    for (final dati2 in kdDati2List) {
      try {
        final list = await _repo.getKecamatanList(kdDati2: dati2);
        allKecamatan.addAll(list);
      } catch (_) {
        // ignore errors for a specific dati2 to allow partial loading
      }
    }

    // Grouping collected per kecamatan (kunci = kdDati2_kdKecamatan)
    final Map<String, double> grouped = {};
    for (final row in rows) {
      final key = '${row.kdDati2}_${row.kdKecamatan}';
      grouped[key] = (grouped[key] ?? 0) + row.pbbYgHarusDibayarSppt;
    }

    // Map nama kecamatan
    final Map<String, String> nameMap = {
      for (final k in allKecamatan)
        '${k.kdDati2}_${k.kdKecamatan}': k.nmKecamatan,
    };

    // Build entity list
    final result = grouped.entries.map((entry) {
      final key = entry.key; // e.g. "71_010"
      final parts = key.split('_');
      final kdKecamatan = parts.length > 1 ? parts[1] : key;
      final collected = entry.value;

      final target =
          DashboardConstants.targetPerKecamatan[key] ??
          DashboardConstants.defaultTargetKecamatan;
      final pct = ((collected / target) * 100).round();
      return DistrictPerformanceEntity(
        kdKecamatan: kdKecamatan,
        name: nameMap[key] ?? 'Kec. $kdKecamatan',
        collected: collected,
        target: target,
        percentage: pct,
        status: _resolveStatus(pct),
      );
    }).toList();

    result.sort((a, b) => b.percentage.compareTo(a.percentage));
    return result;
  }

  DistrictStatus _resolveStatus(int pct) {
    if (pct >= 100) return DistrictStatus.excellent;
    if (pct >= 95) return DistrictStatus.good;
    if (pct >= 85) return DistrictStatus.warning;
    return DistrictStatus.poor;
  }
}
