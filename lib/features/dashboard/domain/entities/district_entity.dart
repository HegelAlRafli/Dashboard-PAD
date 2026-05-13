enum DistrictStatus { excellent, good, warning, poor }

enum DistrictTrend { up, down }

class DistrictEntity {
  const DistrictEntity({
    required this.id,
    required this.kdDati2,
    required this.kdKecamatan,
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
  final String kdDati2;
  final String kdKecamatan;
  final String name;
  final double target;
  final double collected;
  final int percentage;
  final DistrictStatus status;
  final int taxpayers;
  final int properties;
  final DistrictTrend trend;

  /// Composite key untuk lookup target per kecamatan: e.g. "71_010"
  String get compositeKey => '${kdDati2}_$kdKecamatan';

  String get statusLabel {
    switch (status) {
      case DistrictStatus.excellent:
        return 'Sangat Baik';
      case DistrictStatus.good:
        return 'Baik';
      case DistrictStatus.warning:
        return 'Perlu Perhatian';
      case DistrictStatus.poor:
        return 'Tertinggal';
    }
  }

  static String _formatRupiah(double val) {
    if (val >= 1000000000) {
      return 'Rp ${(val / 1000000000).toStringAsFixed(2)}M';
    }
    if (val >= 1000000) return 'Rp ${(val / 1000000).toStringAsFixed(1)}Jt';
    return 'Rp ${val.toStringAsFixed(0)}';
  }

  String get collectedFormatted => _formatRupiah(collected);
  String get targetFormatted => _formatRupiah(target);
}
