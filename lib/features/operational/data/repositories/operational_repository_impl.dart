import 'package:dashboard_pad/features/operational/domain/entities/activity_entity.dart';
import 'package:dashboard_pad/features/operational/domain/repositories/operational_repository.dart';

class OperationalRepositoryImpl implements OperationalRepository {
  const OperationalRepositoryImpl();

  @override
  Future<List<ActivityEntity>> getActivities() async {
    // Simulasi delay jaringan
    await Future.delayed(const Duration(milliseconds: 300));

    return const [
      ActivityEntity(
        id: 1,
        user: 'Ahmad Rizki',
        initials: 'AR',
        action: 'Memperbarui data properti Jl. Sudirman No. 45',
        timestamp: '2 jam yang lalu',
        colorHex: 0xFF3B82F6, // bg-blue-500
      ),
      ActivityEntity(
        id: 2,
        user: 'Siti Nurhaliza',
        initials: 'SN',
        action: 'Menyelesaikan survei area perumahan Blok C',
        timestamp: '4 jam yang lalu',
        colorHex: 0xFFA855F7, // bg-purple-500
      ),
      ActivityEntity(
        id: 3,
        user: 'Budi Santoso',
        initials: 'BS',
        action: 'Menambahkan properti komersial baru di Jl. Gatot Subroto',
        timestamp: '5 jam yang lalu',
        colorHex: 0xFF22C55E, // bg-green-500
      ),
      ActivityEntity(
        id: 4,
        user: 'Dewi Lestari',
        initials: 'DL',
        action: 'Memperbarui penilaian pajak untuk properti ID #8742',
        timestamp: '6 jam yang lalu',
        colorHex: 0xFFF97316, // bg-orange-500
      ),
      ActivityEntity(
        id: 5,
        user: 'Eko Prasetyo',
        initials: 'EP',
        action: 'Memverifikasi dokumen kepemilikan Jl. Thamrin 123',
        timestamp: '1 hari yang lalu',
        colorHex: 0xFF14B8A6, // bg-teal-500
      ),
      ActivityEntity(
        id: 6,
        user: 'Fitri Handayani',
        initials: 'FH',
        action: 'Menyelesaikan inspeksi lapangan di Kecamatan 4',
        timestamp: '1 hari yang lalu',
        colorHex: 0xFFEC4899, // bg-pink-500
      ),
    ];
  }
}
