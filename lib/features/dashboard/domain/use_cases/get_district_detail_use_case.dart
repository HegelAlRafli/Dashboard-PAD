import 'package:dashboard_pad/features/dashboard/domain/entities/dashboard_entities.dart';
import 'package:dashboard_pad/features/dashboard/domain/entities/district_detail_entity.dart';
import 'package:dashboard_pad/features/dashboard/domain/entities/district_entity.dart';
import 'package:dashboard_pad/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:dashboard_pad/features/dashboard/domain/use_cases/get_dashboard_use_cases.dart';

class GetDistrictDetailUseCase {
  const GetDistrictDetailUseCase(this._repository);
  final DashboardRepository _repository;

  Future<DistrictDetailEntity> call({
    required int thnPajak,
    required String compositeKey, // misal: "71_010"
  }) async {
    final parts = compositeKey.split('_');
    final kdDati2 = parts.first;
    final kdKecamatan = parts.last;

    // ── 1. Fetch Data Paralel ──────────────────────────────────────────────────
    final results = await Future.wait([
      _repository.getPaidSpptRows(thnPajak),
      _repository.getKelurahanList(kdDati2: kdDati2, kdKecamatan: kdKecamatan),
      _repository.getKecamatanList(
        kdDati2: kdDati2,
      ), // untuk ambil nama kecamatan
    ]);

    final allRows = results[0] as List<SpptRowEntity>;
    final kelurahanList = results[1] as List<KelurahanEntity>;
    final kecamatanList = results[2] as List<KecamatanEntity>;

    // Filter baris SPPT hanya untuk kecamatan ini
    final districtRows = allRows
        .where((r) => r.kdDati2 == kdDati2 && r.kdKecamatan == kdKecamatan)
        .toList();

    // ── 2. Helper Maps ────────────────────────────────────────────────────────
    final Map<String, String> kelurahanMap = {
      for (final k in kelurahanList) k.kdKelurahan: k.nmKelurahan,
    };
    final String nmKecamatan =
        kecamatanList
            .where((k) => k.kdKecamatan == kdKecamatan)
            .firstOrNull
            ?.nmKecamatan ??
        'Kec. $kdKecamatan';

    // ── 3. Kalkulasi Summary ──────────────────────────────────────────────────
    double totalCollected = 0;
    final Set<String> uniqueWp = {};
    final Map<String, double> collectedPerKelurahan = {};
    final Map<String, double> collectedPerMonth = {};

    for (final row in districtRows) {
      final amount = row.pbbYgHarusDibayarSppt;
      totalCollected += amount;

      // Hitung unique WP dari nama WP
      if (row.nmWp.isNotEmpty) {
        uniqueWp.add(row.nmWp);
      } else {
        uniqueWp.add(
          '${row.kdKelurahan}_${row.tglTerbitSppt}_$amount',
        ); // Fallback unique identifier
      }

      // Grouping per kelurahan
      collectedPerKelurahan[row.kdKelurahan] =
          (collectedPerKelurahan[row.kdKelurahan] ?? 0) + amount;

      // Grouping per bulan (dummy grouping based on tglTerbitSppt)
      // Assuming tglTerbitSppt format is YYYY-MM-DD
      if (row.tglTerbitSppt.length >= 7) {
        final monthKey = row.tglTerbitSppt.substring(5, 7); // MM
        collectedPerMonth[monthKey] =
            (collectedPerMonth[monthKey] ?? 0) + amount;
      }
    }

    final totalProperties = districtRows.length;
    final totalTaxpayers = uniqueWp.length;

    final target =
        DashboardConstants.targetPerKecamatan[compositeKey] ??
        DashboardConstants.defaultTargetKecamatan;
    final pct = target > 0 ? ((totalCollected / target) * 100).round() : 0;
    final status = _resolveStatus(pct);

    // ── 4. Area Tertinggi (Top 3 Kelurahan) ───────────────────────────────────
    final sortedKelurahanKeys = collectedPerKelurahan.keys.toList()
      ..sort(
        (a, b) =>
            collectedPerKelurahan[b]!.compareTo(collectedPerKelurahan[a]!),
      );

    final topAreas = sortedKelurahanKeys.take(3).map((kelKey) {
      final col = collectedPerKelurahan[kelKey] ?? 0;
      final p = totalCollected > 0 ? ((col / totalCollected) * 100).round() : 0;
      return TopAreaEntity(
        area: kelurahanMap[kelKey] ?? 'Kelurahan $kelKey',
        collected: col,
        percentage: p,
      );
    }).toList();

    // ── 5. Jenis Properti (Dummy Proporsional) ────────────────────────────────
    final propertyTypes = [
      PropertyTypeEntity(
        type: 'Residensial',
        count: (totalProperties * 0.6).round(),
        revenue: totalCollected * 0.6,
      ),
      PropertyTypeEntity(
        type: 'Komersial',
        count: (totalProperties * 0.3).round(),
        revenue: totalCollected * 0.3,
      ),
      PropertyTypeEntity(
        type: 'Industri',
        count: (totalProperties * 0.1).round(),
        revenue: totalCollected * 0.1,
      ),
    ];

    // ── 6. Monthly Data (Accumulative) ────────────────────────────────────
    final List<String> monthNames = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun'];
    double cumulativeCollected = 0;
    double cumulativeTarget = 0;
    
    final monthlyData = List.generate(6, (i) {
      final monthStr = (i + 1).toString().padLeft(2, '0');
      final col = collectedPerMonth[monthStr] ?? 0;
      
      cumulativeCollected += col;
      cumulativeTarget += target / 12; // Target bertambah tiap bulan
      
      return MonthlyDataEntity(
        month: monthNames[i],
        collected: cumulativeCollected,
        target: cumulativeTarget,
      );
    });

    return DistrictDetailEntity(
      id: 1, // ID not strictly used anymore, replaced by compositeKey conceptually
      name: nmKecamatan,
      target: target,
      collected: totalCollected,
      percentage: pct,
      status: status.name,
      taxpayers: totalTaxpayers,
      properties: totalProperties,
      trend: pct >= 100 ? 'up' : 'down',
      description:
          'Capaian kecamatan saat ini berada pada angka $pct% dari target.',
      monthlyData: monthlyData,
      propertyTypes: propertyTypes,
      topAreas: topAreas,
    );
  }

  DistrictStatus _resolveStatus(int pct) {
    if (pct >= 100) return DistrictStatus.excellent;
    if (pct >= 95) return DistrictStatus.good;
    if (pct >= 85) return DistrictStatus.warning;
    return DistrictStatus.poor;
  }
}
