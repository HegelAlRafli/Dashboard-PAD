import 'package:dashboard_pad/features/notifications/domain/entities/notification_entity.dart';

/// In-memory singleton yang menyimpan riwayat alert kepatuhan PAD
/// yang sudah di-trigger oleh [NotificationService].
///
/// Digunakan oleh [NotificationRepositoryImpl] agar alert otomatis
/// muncul sebagai history di halaman Notifikasi.
class NotificationHistoryStore {
  NotificationHistoryStore._();
  static final NotificationHistoryStore _instance =
      NotificationHistoryStore._();
  factory NotificationHistoryStore() => _instance;

  final List<NotificationEntity> _items = [];
  int _nextId = 9001;

  /// Seluruh riwayat alert, terbaru di indeks 0.
  List<NotificationEntity> get items => List.unmodifiable(_items);

  /// Tambahkan alert kepatuhan ke riwayat.
  /// Jika alert dengan [id] yang sama sudah ada, data-nya diperbarui.
  void addComplianceAlert({
    required int id,
    required String title,
    required String message,
    required String time,
  }) {
    // Hapus entri lama dengan id yang sama (agar tidak duplikat)
    _items.removeWhere((n) => n.id == id);

    _items.insert(
      0,
      NotificationEntity(
        id: id,
        type: 'warning',
        title: title,
        message: message,
        time: time,
        iconType: 'alert_circle',
        colorType: 'orange',
      ),
    );
  }

  /// Buat id unik baru (untuk keperluan masa depan).
  int nextId() => _nextId++;
}
