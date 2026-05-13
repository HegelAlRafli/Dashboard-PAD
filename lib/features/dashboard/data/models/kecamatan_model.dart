import 'package:dashboard_pad/features/dashboard/domain/entities/dashboard_entities.dart';

/// Model untuk satu kecamatan dari response API wilayah.
class KecamatanModel extends KecamatanEntity {
  const KecamatanModel({
    required super.kdDati2,
    required super.kdKecamatan,
    required super.nmKecamatan,
  });

  factory KecamatanModel.fromJson(Map<String, dynamic> json) {
    return KecamatanModel(
      kdDati2: (json['kdDati2'] as String? ?? '').trim(),
      kdKecamatan: (json['kdKecamatan'] as String? ?? '').trim(),
      nmKecamatan: (json['nmKecamatan'] as String? ?? '-').trim(),
    );
  }
}

/// Response wrapper untuk endpoint `/wilayah/listKecamatan`.
/// oRPC API ini unik, datanya langsung berupa List: `{ "json": [...] }`
class KecamatanListResponse {
  const KecamatanListResponse({required this.rows});
  final List<KecamatanModel> rows;

  factory KecamatanListResponse.fromJson(Map<String, dynamic> json) {
    // PERBAIKAN: Jangan cast json['json'] sebagai Map, melainkan langsung sebagai List<dynamic>.
    // Karena API listKecamatan mengembalikan {"json": [ {...}, {...} ]}
    final rawRows = json['json'] as List<dynamic>? ?? [];

    return KecamatanListResponse(
      rows: rawRows
          .map((e) => KecamatanModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
