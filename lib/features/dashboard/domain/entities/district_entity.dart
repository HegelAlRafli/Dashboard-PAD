enum DistrictStatus { excellent, good, warning, poor }
enum DistrictTrend { up, down }

class DistrictEntity {
  const DistrictEntity({
    required this.id,
    required this.name,
    required this.target,
    required this.collected,
    required this.percentage,
    required this.status,
    required this.taxpayers,
    required this.properties,
    required this.trend,
  });

  final int id;
  final String name;
  final double target;
  final double collected;
  final int percentage;
  final DistrictStatus status;
  final int taxpayers;
  final int properties;
  final DistrictTrend trend;

  String get statusLabel {
    switch (status) {
      case DistrictStatus.excellent: return 'Sangat Baik';
      case DistrictStatus.good:      return 'Baik';
      case DistrictStatus.warning:   return 'Perlu Perhatian';
      case DistrictStatus.poor:      return 'Tertinggal';
    }
  }

  String get collectedFormatted =>
      'Rp ${(collected / 1000000000).toStringAsFixed(2)}M';

  String get targetFormatted =>
      'Rp ${(target / 1000000000).toStringAsFixed(2)}M';
}
