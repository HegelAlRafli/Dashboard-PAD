import 'package:dashboard_pad/features/dashboard/domain/entities/dashboard_entities.dart';

/// Kontrak untuk semua data Dashboard yang berasal dari API PBB.
abstract interface class DashboardRepository {
  /// Mengambil seluruh SPPT yang sudah dibayar (statusPembayaran: "1").
  /// Digunakan untuk Summary + Chart + grouping Kecamatan.
  Future<List<SpptRowEntity>> getPaidSpptRows(int thnPajak);

  /// Mengambil jumlah WP yang belum bayar (statusPembayaran: "0") → field `total`.
  Future<int> getUnpaidWpCount(int thnPajak);

  /// Mengambil daftar kecamatan dari wilayah API.
  Future<List<KecamatanEntity>> getKecamatanList({required String kdDati2});
}

/// Row SPPT individual — digunakan oleh lapisan Domain untuk kalkulasi.
class SpptRowEntity {
  const SpptRowEntity({
    required this.kdDati2,
    required this.kdKecamatan,
    required this.pbbYgHarusDibayarSppt,
    required this.tglTerbitSppt,
    required this.nmWpSppt,
  });

  final String kdDati2;
  final String kdKecamatan;
  final double pbbYgHarusDibayarSppt;
  final String nmWpSppt;

  /// Format: "YYYY-MM-DD" – digunakan untuk grouping bulanan.
  final String tglTerbitSppt;
}
