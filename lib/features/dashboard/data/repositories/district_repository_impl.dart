import '../../domain/entities/district_entity.dart';
import '../../domain/repositories/district_repository.dart';

// Stub — ganti dengan HTTP data source saat API tersedia.
class DistrictRepositoryImpl implements DistrictRepository {
  const DistrictRepositoryImpl();

  @override
  Future<List<DistrictEntity>> getDistricts() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return const [
      DistrictEntity(id: 1, kdDati2: '71', kdKecamatan: '010', name: 'Kec. Menteng',        target: 5000000000, collected: 5600000000, percentage: 112, status: DistrictStatus.excellent, taxpayers: 1247, properties: 892, trend: DistrictTrend.up),
      DistrictEntity(id: 2, kdDati2: '71', kdKecamatan: '020', name: 'Kec. Tanah Abang',    target: 4500000000, collected: 4725000000, percentage: 105, status: DistrictStatus.excellent, taxpayers: 1134, properties: 756, trend: DistrictTrend.up),
      DistrictEntity(id: 3, kdDati2: '71', kdKecamatan: '030', name: 'Kec. Gambir',         target: 3800000000, collected: 3838000000, percentage: 101, status: DistrictStatus.good,      taxpayers: 945,  properties: 623, trend: DistrictTrend.up),
      DistrictEntity(id: 4, kdDati2: '71', kdKecamatan: '040', name: 'Kec. Sawah Besar',    target: 3200000000, collected: 3168000000, percentage: 99,  status: DistrictStatus.good,      taxpayers: 823,  properties: 534, trend: DistrictTrend.down),
      DistrictEntity(id: 5, kdDati2: '72', kdKecamatan: '010', name: 'Kec. Kemayoran',      target: 4200000000, collected: 4032000000, percentage: 96,  status: DistrictStatus.warning,   taxpayers: 1089, properties: 698, trend: DistrictTrend.down),
      DistrictEntity(id: 6, kdDati2: '72', kdKecamatan: '020', name: 'Kec. Senen',          target: 2800000000, collected: 2576000000, percentage: 92,  status: DistrictStatus.warning,   taxpayers: 712,  properties: 456, trend: DistrictTrend.down),
      DistrictEntity(id: 7, kdDati2: '72', kdKecamatan: '030', name: 'Kec. Cempaka Putih',  target: 3500000000, collected: 3045000000, percentage: 87,  status: DistrictStatus.poor,      taxpayers: 891,  properties: 587, trend: DistrictTrend.down),
      DistrictEntity(id: 8, kdDati2: '72', kdKecamatan: '040', name: 'Kec. Johar Baru',     target: 3100000000, collected: 2542000000, percentage: 82,  status: DistrictStatus.poor,      taxpayers: 834,  properties: 512, trend: DistrictTrend.down),
    ];
  }
}
