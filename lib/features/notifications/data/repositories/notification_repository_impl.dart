import 'package:dashboard_pad/core/services/notification_history_store.dart';
import 'package:dashboard_pad/features/notifications/domain/entities/notification_entity.dart';
import 'package:dashboard_pad/features/notifications/domain/repositories/notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  const NotificationRepositoryImpl();

  // ── Notifikasi statis (simulasi data dari server) ─────────────────────────
  static const List<NotificationEntity> _staticNotifications = [
    NotificationEntity(
      id: 1,
      type: 'success',
      title: 'Target Tercapai',
      message: 'Kecamatan Menteng berhasil mencapai 112% dari target bulan ini',
      time: '10 menit yang lalu',
      iconType: 'check_circle',
      colorType: 'emerald',
    ),
    NotificationEntity(
      id: 2,
      type: 'warning',
      title: 'Peringatan Kinerja',
      message: 'Kecamatan Johar Baru masih 18% di bawah target. Perlu tindakan segera.',
      time: '1 jam yang lalu',
      iconType: 'alert_circle',
      colorType: 'orange',
    ),
    NotificationEntity(
      id: 3,
      type: 'info',
      title: 'Data Berhasil Diperbarui',
      message: 'Ahmad Rizki telah memperbarui data properti Jl. Sudirman No. 45',
      time: '2 jam yang lalu',
      iconType: 'info',
      colorType: 'blue',
    ),
    NotificationEntity(
      id: 4,
      type: 'success',
      title: 'Survei Selesai',
      message: 'Siti Nurhaliza menyelesaikan survei area perumahan Blok C',
      time: '4 jam yang lalu',
      iconType: 'check_circle',
      colorType: 'emerald',
    ),
    NotificationEntity(
      id: 5,
      type: 'warning',
      title: 'Pembayaran Tertunda',
      message: '15 wajib pajak memiliki tunggakan lebih dari 30 hari',
      time: '5 jam yang lalu',
      iconType: 'clock',
      colorType: 'orange',
    ),
    NotificationEntity(
      id: 6,
      type: 'info',
      title: 'Laporan Bulanan',
      message: 'Laporan pendapatan bulan Juni telah tersedia',
      time: '1 hari yang lalu',
      iconType: 'info',
      colorType: 'blue',
    ),
  ];

  @override
  Future<List<NotificationEntity>> getNotifications() async {
    // Simulasi delay jaringan
    await Future.delayed(const Duration(milliseconds: 300));

    // Alert otomatis dari DashboardBloc selalu muncul paling atas
    final alertHistory = NotificationHistoryStore().items;
    return [...alertHistory, ..._staticNotifications];
  }
}

