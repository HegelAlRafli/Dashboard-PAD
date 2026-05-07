import '../../domain/entities/district_detail_entity.dart';
import '../../domain/repositories/district_detail_repository.dart';

// Stub — ganti dengan HTTP data source saat API tersedia.
class DistrictDetailRepositoryImpl implements DistrictDetailRepository {
  const DistrictDetailRepositoryImpl();

  static const _data = <int, DistrictDetailEntity>{
    1: DistrictDetailEntity(
      id: 1, name: 'Kec. Menteng', target: 5000000000, collected: 5600000000,
      percentage: 112, status: 'excellent', taxpayers: 1247, properties: 892, trend: 'up',
      description: 'Kecamatan Menteng merupakan wilayah dengan tingkat kepatuhan pajak tertinggi dengan capaian 112% dari target yang ditetapkan.',
      monthlyData: [
        MonthlyDataEntity(month: 'Jan', collected: 650000000,  target: 580000000),
        MonthlyDataEntity(month: 'Feb', collected: 720000000,  target: 620000000),
        MonthlyDataEntity(month: 'Mar', collected: 850000000,  target: 750000000),
        MonthlyDataEntity(month: 'Apr', collected: 920000000,  target: 830000000),
        MonthlyDataEntity(month: 'Mei', collected: 1050000000, target: 950000000),
        MonthlyDataEntity(month: 'Jun', collected: 1410000000, target: 1270000000),
      ],
      propertyTypes: [
        PropertyTypeEntity(type: 'Komersial',   count: 412, revenue: 3200000000),
        PropertyTypeEntity(type: 'Residensial', count: 380, revenue: 1800000000),
        PropertyTypeEntity(type: 'Industri',    count: 100, revenue: 600000000),
      ],
      topAreas: [
        TopAreaEntity(area: 'Menteng Dalam', collected: 1200000000, percentage: 21),
        TopAreaEntity(area: 'Menteng Atas',  collected: 980000000,  percentage: 18),
        TopAreaEntity(area: 'Kebon Sirih',   collected: 850000000,  percentage: 15),
      ],
    ),
    2: DistrictDetailEntity(
      id: 2, name: 'Kec. Tanah Abang', target: 4500000000, collected: 4725000000,
      percentage: 105, status: 'excellent', taxpayers: 1134, properties: 756, trend: 'up',
      description: 'Kecamatan Tanah Abang mencapai 105% dari target dengan kontribusi signifikan dari sektor perdagangan.',
      monthlyData: [
        MonthlyDataEntity(month: 'Jan', collected: 580000000,  target: 550000000),
        MonthlyDataEntity(month: 'Feb', collected: 650000000,  target: 600000000),
        MonthlyDataEntity(month: 'Mar', collected: 750000000,  target: 700000000),
        MonthlyDataEntity(month: 'Apr', collected: 820000000,  target: 780000000),
        MonthlyDataEntity(month: 'Mei', collected: 925000000,  target: 870000000),
        MonthlyDataEntity(month: 'Jun', collected: 1000000000, target: 1000000000),
      ],
      propertyTypes: [
        PropertyTypeEntity(type: 'Komersial',   count: 456, revenue: 2900000000),
        PropertyTypeEntity(type: 'Residensial', count: 250, revenue: 1425000000),
        PropertyTypeEntity(type: 'Industri',    count: 50,  revenue: 400000000),
      ],
      topAreas: [
        TopAreaEntity(area: 'Petojo Selatan', collected: 1050000000, percentage: 22),
        TopAreaEntity(area: 'Kampung Bali',   collected: 890000000,  percentage: 19),
        TopAreaEntity(area: 'Kebon Kacang',   collected: 720000000,  percentage: 15),
      ],
    ),
    3: DistrictDetailEntity(
      id: 3, name: 'Kec. Gambir', target: 3800000000, collected: 3838000000,
      percentage: 101, status: 'good', taxpayers: 945, properties: 623, trend: 'up',
      description: 'Kecamatan Gambir berhasil melampaui target dengan capaian 101%, didorong oleh sektor komersial yang kuat.',
      monthlyData: [
        MonthlyDataEntity(month: 'Jan', collected: 520000000, target: 510000000),
        MonthlyDataEntity(month: 'Feb', collected: 580000000, target: 570000000),
        MonthlyDataEntity(month: 'Mar', collected: 660000000, target: 650000000),
        MonthlyDataEntity(month: 'Apr', collected: 720000000, target: 710000000),
        MonthlyDataEntity(month: 'Mei', collected: 800000000, target: 790000000),
        MonthlyDataEntity(month: 'Jun', collected: 558000000, target: 570000000),
      ],
      propertyTypes: [
        PropertyTypeEntity(type: 'Komersial',   count: 320, revenue: 2100000000),
        PropertyTypeEntity(type: 'Residensial', count: 250, revenue: 1400000000),
        PropertyTypeEntity(type: 'Industri',    count: 53,  revenue: 338000000),
      ],
      topAreas: [
        TopAreaEntity(area: 'Petojo Utara',  collected: 900000000, percentage: 23),
        TopAreaEntity(area: 'Cideng',        collected: 750000000, percentage: 20),
        TopAreaEntity(area: 'Gambir Selatan',collected: 600000000, percentage: 16),
      ],
    ),
    4: DistrictDetailEntity(
      id: 4, name: 'Kec. Sawah Besar', target: 3200000000, collected: 3168000000,
      percentage: 99, status: 'good', taxpayers: 823, properties: 534, trend: 'down',
      description: 'Kecamatan Sawah Besar hampir mencapai target dengan capaian 99%. Perlu sedikit peningkatan untuk melampaui target.',
      monthlyData: [
        MonthlyDataEntity(month: 'Jan', collected: 430000000, target: 440000000),
        MonthlyDataEntity(month: 'Feb', collected: 490000000, target: 500000000),
        MonthlyDataEntity(month: 'Mar', collected: 560000000, target: 570000000),
        MonthlyDataEntity(month: 'Apr', collected: 620000000, target: 630000000),
        MonthlyDataEntity(month: 'Mei', collected: 700000000, target: 710000000),
        MonthlyDataEntity(month: 'Jun', collected: 368000000, target: 350000000),
      ],
      propertyTypes: [
        PropertyTypeEntity(type: 'Komersial',   count: 280, revenue: 1800000000),
        PropertyTypeEntity(type: 'Residensial', count: 210, revenue: 1100000000),
        PropertyTypeEntity(type: 'Industri',    count: 44,  revenue: 268000000),
      ],
      topAreas: [
        TopAreaEntity(area: 'Pasar Baru',   collected: 750000000, percentage: 24),
        TopAreaEntity(area: 'Karang Anyar', collected: 620000000, percentage: 20),
        TopAreaEntity(area: 'Mangga Dua',   collected: 510000000, percentage: 16),
      ],
    ),
    5: DistrictDetailEntity(
      id: 5, name: 'Kec. Kemayoran', target: 4200000000, collected: 4032000000,
      percentage: 96, status: 'warning', taxpayers: 1089, properties: 698, trend: 'down',
      description: 'Kecamatan Kemayoran berada pada 96% dari target. Diperlukan perhatian khusus untuk meningkatkan realisasi.',
      monthlyData: [
        MonthlyDataEntity(month: 'Jan', collected: 560000000, target: 590000000),
        MonthlyDataEntity(month: 'Feb', collected: 620000000, target: 650000000),
        MonthlyDataEntity(month: 'Mar', collected: 700000000, target: 730000000),
        MonthlyDataEntity(month: 'Apr', collected: 760000000, target: 800000000),
        MonthlyDataEntity(month: 'Mei', collected: 840000000, target: 880000000),
        MonthlyDataEntity(month: 'Jun', collected: 552000000, target: 550000000),
      ],
      propertyTypes: [
        PropertyTypeEntity(type: 'Residensial', count: 380, revenue: 2100000000),
        PropertyTypeEntity(type: 'Komersial',   count: 250, revenue: 1600000000),
        PropertyTypeEntity(type: 'Industri',    count: 68,  revenue: 332000000),
      ],
      topAreas: [
        TopAreaEntity(area: 'Kemayoran',      collected: 950000000, percentage: 24),
        TopAreaEntity(area: 'Harapan Mulia',  collected: 780000000, percentage: 19),
        TopAreaEntity(area: 'Serdang',        collected: 650000000, percentage: 16),
      ],
    ),
    6: DistrictDetailEntity(
      id: 6, name: 'Kec. Senen', target: 2800000000, collected: 2576000000,
      percentage: 92, status: 'warning', taxpayers: 712, properties: 456, trend: 'down',
      description: 'Kecamatan Senen mencapai 92% dari target. Sektor perdagangan perlu didorong lebih lanjut.',
      monthlyData: [
        MonthlyDataEntity(month: 'Jan', collected: 360000000, target: 400000000),
        MonthlyDataEntity(month: 'Feb', collected: 400000000, target: 440000000),
        MonthlyDataEntity(month: 'Mar', collected: 440000000, target: 480000000),
        MonthlyDataEntity(month: 'Apr', collected: 480000000, target: 530000000),
        MonthlyDataEntity(month: 'Mei', collected: 530000000, target: 580000000),
        MonthlyDataEntity(month: 'Jun', collected: 366000000, target: 370000000),
      ],
      propertyTypes: [
        PropertyTypeEntity(type: 'Komersial',   count: 230, revenue: 1400000000),
        PropertyTypeEntity(type: 'Residensial', count: 186, revenue: 900000000),
        PropertyTypeEntity(type: 'Industri',    count: 40,  revenue: 276000000),
      ],
      topAreas: [
        TopAreaEntity(area: 'Senen',       collected: 620000000, percentage: 24),
        TopAreaEntity(area: 'Bungur',      collected: 510000000, percentage: 20),
        TopAreaEntity(area: 'Kwitang',     collected: 420000000, percentage: 16),
      ],
    ),
    7: DistrictDetailEntity(
      id: 7, name: 'Kec. Cempaka Putih', target: 3500000000, collected: 3045000000,
      percentage: 87, status: 'poor', taxpayers: 891, properties: 587, trend: 'down',
      description: 'Kecamatan Cempaka Putih masih tertinggal 13% dari target. Diperlukan strategi intensif untuk meningkatkan pemungutan.',
      monthlyData: [
        MonthlyDataEntity(month: 'Jan', collected: 420000000, target: 480000000),
        MonthlyDataEntity(month: 'Feb', collected: 450000000, target: 520000000),
        MonthlyDataEntity(month: 'Mar', collected: 480000000, target: 550000000),
        MonthlyDataEntity(month: 'Apr', collected: 510000000, target: 600000000),
        MonthlyDataEntity(month: 'Mei', collected: 545000000, target: 650000000),
        MonthlyDataEntity(month: 'Jun', collected: 640000000, target: 700000000),
      ],
      propertyTypes: [
        PropertyTypeEntity(type: 'Residensial', count: 412, revenue: 1750000000),
        PropertyTypeEntity(type: 'Komersial',   count: 145, revenue: 1095000000),
        PropertyTypeEntity(type: 'Industri',    count: 30,  revenue: 200000000),
      ],
      topAreas: [
        TopAreaEntity(area: 'Cempaka Putih Timur', collected: 850000000, percentage: 28),
        TopAreaEntity(area: 'Cempaka Putih Barat', collected: 720000000, percentage: 24),
        TopAreaEntity(area: 'Rawasari',            collected: 650000000, percentage: 21),
      ],
    ),
    8: DistrictDetailEntity(
      id: 8, name: 'Kec. Johar Baru', target: 3100000000, collected: 2542000000,
      percentage: 82, status: 'poor', taxpayers: 834, properties: 512, trend: 'down',
      description: 'Kecamatan Johar Baru memerlukan perhatian serius dengan capaian 82% dari target yang ditetapkan.',
      monthlyData: [
        MonthlyDataEntity(month: 'Jan', collected: 350000000, target: 430000000),
        MonthlyDataEntity(month: 'Feb', collected: 380000000, target: 470000000),
        MonthlyDataEntity(month: 'Mar', collected: 410000000, target: 510000000),
        MonthlyDataEntity(month: 'Apr', collected: 440000000, target: 550000000),
        MonthlyDataEntity(month: 'Mei', collected: 470000000, target: 590000000),
        MonthlyDataEntity(month: 'Jun', collected: 492000000, target: 550000000),
      ],
      propertyTypes: [
        PropertyTypeEntity(type: 'Residensial', count: 350, revenue: 1400000000),
        PropertyTypeEntity(type: 'Komersial',   count: 132, revenue: 900000000),
        PropertyTypeEntity(type: 'Industri',    count: 30,  revenue: 242000000),
      ],
      topAreas: [
        TopAreaEntity(area: 'Johar Baru',   collected: 680000000, percentage: 27),
        TopAreaEntity(area: 'Galur',        collected: 560000000, percentage: 22),
        TopAreaEntity(area: 'Tanah Tinggi', collected: 470000000, percentage: 18),
      ],
    ),
  };

  @override
  Future<DistrictDetailEntity?> getDistrictDetail(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _data[id] ?? _data[1];
  }
}
