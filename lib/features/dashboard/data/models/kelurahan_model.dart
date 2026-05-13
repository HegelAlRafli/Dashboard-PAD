import 'package:dashboard_pad/features/dashboard/domain/entities/dashboard_entities.dart';

class KelurahanModel extends KelurahanEntity {
  const KelurahanModel({
    required super.kdDati2,
    required super.kdKecamatan,
    required super.kdKelurahan,
    required super.nmKelurahan,
  });

  factory KelurahanModel.fromJson(Map<String, dynamic> json) {
    return KelurahanModel(
      kdDati2: (json['kdDati2'] as String? ?? '').trim(),
      kdKecamatan: (json['kdKecamatan'] as String? ?? '').trim(),
      kdKelurahan: (json['kdKelurahan'] as String? ?? '').trim(),
      nmKelurahan: (json['nmKelurahan'] as String? ?? '').trim(),
    );
  }
}
