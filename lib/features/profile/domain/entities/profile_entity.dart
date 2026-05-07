class ProfileEntity {
  const ProfileEntity({
    required this.id,
    required this.name,
    required this.title,
    required this.email,
    required this.employeeId,
    required this.status,
    required this.initials,
  });

  final String id;
  final String name;
  final String title;
  final String email;
  final String employeeId;
  final String status;
  final String initials;
}
