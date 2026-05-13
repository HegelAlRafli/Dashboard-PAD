import 'package:dashboard_pad/features/dashboard/domain/repositories/dashboard_repository.dart';

/// Model untuk satu row SPPT dari response API.
class SpptRowModel extends SpptRowEntity {
  const SpptRowModel({
    required super.kdDati2,
    required super.kdKecamatan,
    required super.kdKelurahan,
    required super.pbbYgHarusDibayarSppt,
    required super.tglTerbitSppt,
    required super.nmWp,
    required super.njkpSppt,
  });

  factory SpptRowModel.fromJson(Map<String, dynamic> json) {
    return SpptRowModel(
      kdDati2: (json['kdDati2'] as String? ?? '').trim(),
      kdKecamatan: (json['kdKecamatan'] as String? ?? '').trim(),
      kdKelurahan: (json['kdKelurahan'] as String? ?? '').trim(),
      pbbYgHarusDibayarSppt: _toDouble(json['pbbYgHarusDibayarSppt']),
      tglTerbitSppt:
          json['tglTerbitSppt'] as String? ??
          json['tglCetakSppt'] as String? ??
          '1970-01-01',
      nmWp: json['nmWpSppt'] as String? ?? json['nmWp'] as String? ?? '',
      njkpSppt: _toDouble(json['njkpSppt']),
    );
  }

  static double _toDouble(dynamic val) {
    if (val == null) return 0;
    if (val is num) return val.toDouble();
    return double.tryParse(val.toString()) ?? 0;
  }
}

/// Response wrapper untuk endpoint `/sppt/list`.
class SpptListResponse {
  const SpptListResponse({required this.rows, required this.total});

  final List<SpptRowModel> rows;
  final int total;

  /// oRPC membungkus data di dalam `{"json": { "rows": [...], "total": N }}`
  factory SpptListResponse.fromJson(Map<String, dynamic> json) {
    final inner = json['json'] as Map<String, dynamic>? ?? json;
    final rawRows = inner['rows'] as List<dynamic>? ?? [];
    return SpptListResponse(
      rows: rawRows
          .map((e) => SpptRowModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: _toInt(inner['total']),
    );
  }

  static int _toInt(dynamic val) {
    if (val == null) return 0;
    if (val is int) return val;
    return int.tryParse(val.toString()) ?? 0;
  }
}
