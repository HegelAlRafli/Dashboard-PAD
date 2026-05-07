class ActivityChangeEntity {
  const ActivityChangeEntity({
    required this.field,
    required this.oldValue,
    required this.newValue,
  });
  final String field;
  final String oldValue;
  final String newValue;
}

class ActivityDetailEntity {
  const ActivityDetailEntity({
    required this.id,
    required this.user,
    required this.initials,
    required this.colorHex,
    required this.action,
    required this.timestamp,
    required this.fullDescription,
    required this.location,
    required this.date,
    required this.propertyId,
    required this.changes,
  });

  final int id;
  final String user;
  final String initials;
  final int colorHex;
  final String action;
  final String timestamp;
  final String fullDescription;
  final String location;
  final String date;
  final String propertyId;
  final List<ActivityChangeEntity> changes;
}
