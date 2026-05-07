import 'package:dashboard_pad/features/operational/domain/entities/activity_detail_entity.dart';
import 'package:dashboard_pad/features/operational/domain/repositories/activity_detail_repository.dart';

class ActivityDetailRepositoryImpl implements ActivityDetailRepository {
  const ActivityDetailRepositoryImpl();

  static const _data = <int, ActivityDetailEntity>{
    1: ActivityDetailEntity(
      id: 1,
      user: 'Ahmad Rizki',
      initials: 'AR',
      colorHex: 0xFF3B82F6, // bg-blue-500
      action: 'Memperbarui data properti Jl. Sudirman No. 45',
      timestamp: '2 jam yang lalu',
      fullDescription: 'Melakukan pembaruan data properti komersial di Jl. Sudirman No. 45. Data yang diperbarui meliputi luas bangunan, nilai jual objek pajak (NJOP), dan status kepemilikan.',
      location: 'Jl. Sudirman No. 45, Kec. Tanah Abang',
      date: '30 April 2026, 14:30 WIB',
      propertyId: 'PRO-2026-04-0145',
      changes: [
        ActivityChangeEntity(field: 'Luas Bangunan', oldValue: '250 m²', newValue: '275 m²'),
        ActivityChangeEntity(field: 'NJOP', oldValue: 'Rp 2.500.000.000', newValue: 'Rp 2.750.000.000'),
        ActivityChangeEntity(field: 'Status Kepemilikan', oldValue: 'Perorangan', newValue: 'Badan Usaha'),
      ],
    ),
    2: ActivityDetailEntity(
      id: 2,
      user: 'Siti Nurhaliza',
      initials: 'SN',
      colorHex: 0xFFA855F7, // bg-purple-500
      action: 'Menyelesaikan survei area perumahan Blok C',
      timestamp: '4 jam yang lalu',
      fullDescription: 'Menyelesaikan survei lapangan untuk area perumahan Blok C dengan total 24 unit rumah. Survei mencakup verifikasi data fisik bangunan dan wawancara dengan wajib pajak.',
      location: 'Perumahan Griya Asri Blok C, Kec. Menteng',
      date: '30 April 2026, 12:15 WIB',
      propertyId: 'SURVEY-2026-04-0089',
      changes: [
        ActivityChangeEntity(field: 'Unit Tersurvei', oldValue: '0', newValue: '24'),
        ActivityChangeEntity(field: 'Data Terverifikasi', oldValue: '0%', newValue: '100%'),
        ActivityChangeEntity(field: 'Status', oldValue: 'Menunggu', newValue: 'Selesai'),
      ],
    ),
    3: ActivityDetailEntity(
      id: 3,
      user: 'Budi Santoso',
      initials: 'BS',
      colorHex: 0xFF22C55E, // bg-green-500
      action: 'Menambahkan properti komersial baru di Jl. Gatot Subroto',
      timestamp: '5 jam yang lalu',
      fullDescription: 'Menambahkan data properti komersial baru berupa gedung perkantoran 8 lantai di Jl. Gatot Subroto. Properti ini merupakan objek pajak baru yang belum terdaftar sebelumnya.',
      location: 'Jl. Gatot Subroto Kav. 18, Kec. Tanah Abang',
      date: '30 April 2026, 11:45 WIB',
      propertyId: 'PRO-2026-04-0146',
      changes: [
        ActivityChangeEntity(field: 'Jenis Properti', oldValue: '-', newValue: 'Gedung Perkantoran'),
        ActivityChangeEntity(field: 'Luas Tanah', oldValue: '-', newValue: '1.200 m²'),
        ActivityChangeEntity(field: 'Luas Bangunan', oldValue: '-', newValue: '8.400 m²'),
        ActivityChangeEntity(field: 'NJOP Estimasi', oldValue: '-', newValue: 'Rp 42.000.000.000'),
      ],
    ),
  };

  @override
  Future<ActivityDetailEntity?> getActivityDetail(int id) async {
    // Simulasi jaringan
    await Future.delayed(const Duration(milliseconds: 300));
    return _data[id] ?? _data[1]; // fallback ke id 1 jika tidak ada
  }
}
