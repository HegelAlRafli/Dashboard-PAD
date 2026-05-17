import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:intl/intl.dart';
import 'package:dashboard_pad/core/services/notification_history_store.dart';

/// Singleton helper untuk menampilkan notifikasi lokal kepatuhan pajak.
class NotificationService {
  NotificationService._();
  static final NotificationService _instance = NotificationService._();
  factory NotificationService() => _instance;

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static const _channelId = 'pad_compliance_alert';
  static const _channelName = 'Peringatan Kepatuhan PAD';
  static const _channelDesc =
      'Notifikasi otomatis saat capaian pembayaran PBB di bawah ambang batas';

  bool _initialized = false;

  /// Inisialisasi plugin — panggil sekali dari `main()`.
  Future<void> init() async {
    if (_initialized) return;

    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    await _plugin.initialize(
      const InitializationSettings(
        android: androidSettings,
        iOS: iosSettings,
      ),
    );

    // Buat channel notifikasi (hanya Android 8+)
    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(
          const AndroidNotificationChannel(
            _channelId,
            _channelName,
            description: _channelDesc,
            importance: Importance.high,
          ),
        );

    // Minta izin runtime pada Android 13+
    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.requestNotificationsPermission();

    _initialized = true;
  }

  /// Tampilkan notifikasi peringatan kepatuhan.
  ///
  /// [percentage]  – capaian saat ini (0–100).
  /// [collected]   – total terkumpul dalam Rupiah.
  /// [target]      – target APBD dalam Rupiah.
  Future<void> showComplianceAlert({
    required int percentage,
    required double collected,
    required double target,
  }) async {
    if (!_initialized) await init();

    final fmt = NumberFormat('#,##0.00', 'id_ID');
    final collectedStr = 'Rp ${fmt.format(collected / 1000000)} Juta';
    final targetStr = 'Rp ${fmt.format(target / 1000000)} Juta';
    const notifId = 9001;
    const title = '⚠️ Peringatan Kepatuhan PAD';
    final body =
        'Capaian saat ini baru $percentage% (Terkumpul $collectedStr dari Target $targetStr). Segera evaluasi kinerja!';

    // ── Simpan ke history store agar muncul di halaman Notifikasi ────────────
    final now = DateTime.now();
    final timeLabel =
        '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year} '
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    NotificationHistoryStore().addComplianceAlert(
      id: notifId,
      title: title,
      message: body,
      time: timeLabel,
    );

    // ── Kirim notifikasi sistem (tray) ────────────────────────────────────────
    const androidDetails = AndroidNotificationDetails(
      _channelId,
      _channelName,
      channelDescription: _channelDesc,
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    await _plugin.show(
      notifId,
      title,
      body,
      const NotificationDetails(android: androidDetails),
    );
  }
}

