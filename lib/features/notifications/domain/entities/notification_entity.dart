class NotificationEntity {
  const NotificationEntity({
    required this.id,
    required this.type,
    required this.title,
    required this.message,
    required this.time,
    required this.iconType,
    required this.colorType,
  });

  final int id;
  final String type; // 'success', 'warning', 'info'
  final String title;
  final String message;
  final String time;
  final String iconType; // 'check_circle', 'alert_circle', 'info', 'clock'
  final String colorType; // 'emerald', 'orange', 'blue'
}
