import 'package:dashboard_pad/features/dashboard/domain/entities/dashboard_entities.dart';
import 'package:dashboard_pad/features/dashboard/domain/entities/district_entity.dart';
import 'package:dashboard_pad/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:dashboard_pad/features/dashboard/domain/use_cases/get_dashboard_use_cases.dart';

/// UseCase untuk halaman DistrictsPage.
/// Mengambil SPPT rows + semua kecamatan secara paralel (Future.wait),
/// lalu menghitung stats per kecamatan menggunakan composite key (kdDati2_kdKecamatan).
class GetDistrictsFromApiUseCase {
  const GetDistrictsFromApiUseCase(this._repo);
  final DashboardRepository _repo;

  Future<List<DistrictEntity>> call({
    required int thnPajak,
    required List<String> kdDati2List,
  }) async {
    // ── Parallel fetch ────────────────────────────────────────────────────────
    final results = await Future.wait([
      _repo.getPaidSpptRows(thnPajak),
      Future.wait(
        kdDati2List.map(
          (dati2) => _repo
              .getKecamatanList(kdDati2: dati2)
              .catchError((_) => <KecamatanEntity>[]),
        ),
      ),
    ]);

    final rows = results[0] as List<SpptRowEntity>;
    final kecamatanNested = results[1] as List<List<KecamatanEntity>>;
    final allKecamatan = kecamatanNested.expand((list) => list).toList();

    // ── Build nama map: compositeKey → nmKecamatan ────────────────────────────
    final Map<String, String> nameMap = {
      for (final k in allKecamatan)
        '${k.kdDati2}_${k.kdKecamatan}': k.nmKecamatan,
    };
    final Map<String, String> dati2Map = {
      for (final k in allKecamatan) '${k.kdDati2}_${k.kdKecamatan}': k.kdDati2,
    };
    final Map<String, String> kecMap = {
      for (final k in allKecamatan)
        '${k.kdDati2}_${k.kdKecamatan}': k.kdKecamatan,
    };

    // ── Grouping per composite key ─────────────────────────────────────────────
    final Map<String, double> collected = {};
    final Map<String, int> properties = {};
    final Map<String, Set<String>> wpUnique = {};

    for (final row in rows) {
      final key = '${row.kdDati2}_${row.kdKecamatan}';
      collected[key] = (collected[key] ?? 0) + row.pbbYgHarusDibayarSppt;
      properties[key] = (properties[key] ?? 0) + 1;
      wpUnique[key] ??= {};
      // nmWpSppt ada di row: gunakan kdKecamatan+noUrut sebagai proxy jika tidak ada nmWp
      // SpptRowEntity tidak menyimpan nmWp, tapi kita bisa count distinct dari tglTerbitSppt+noUrut
      // Untuk distinct WP yang akurat, tambahkan kdKelurahan_noUrut sebagai proxy unique WP
      wpUnique[key]!.add(
        row.nmWpSppt,
      ); // placeholder: nanti bisa diganti nmWp jika model diupdate
    }

    // ── Determine which keys exist (either in SPPT data or kecamatan list) ────
    final allKeys = {...collected.keys, ...nameMap.keys};

    int idCounter = 1;
    final List<DistrictEntity> result = allKeys.map((key) {
      final col = collected[key] ?? 0;
      final props = properties[key] ?? 0;
      final wp = wpUnique[key]?.length ?? 0;
      final kdDati2 = dati2Map[key] ?? key.split('_').first;
      final kdKec = kecMap[key] ?? key.split('_').last;
      final target =
          DashboardConstants.targetPerKecamatan[key] ??
          DashboardConstants.defaultTargetKecamatan;
      final pct = ((col / target) * 100).round();
      final status = _resolveStatus(pct);

      return DistrictEntity(
        id: idCounter++,
        kdDati2: kdDati2,
        kdKecamatan: kdKec,
        name: nameMap[key] ?? 'Kec. $kdKec',
        target: target,
        collected: col,
        percentage: pct,
        status: status,
        taxpayers: wp,
        properties: props,
        trend: pct >= 100 ? DistrictTrend.up : DistrictTrend.down,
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
