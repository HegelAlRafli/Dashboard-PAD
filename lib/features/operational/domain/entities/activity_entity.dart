class ActivityEntity {
  const ActivityEntity({
    required this.id,
    required this.user,
    required this.initials,
    required this.action,
    required this.timestamp,
    required this.colorHex,
  });

  final int id;
  final String user;
  final String initials;
  final String action;
  final String timestamp;
  final int colorHex; // e.g. 0xFF3B82F6
}
