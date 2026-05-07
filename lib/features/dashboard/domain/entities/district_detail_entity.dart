class MonthlyDataEntity {
  const MonthlyDataEntity({
    required this.month,
    required this.collected,
    required this.target,
  });
  final String month;
  final double collected;
  final double target;
}

class PropertyTypeEntity {
  const PropertyTypeEntity({
    required this.type,
    required this.count,
    required this.revenue,
  });
  final String type;
  final int count;
  final double revenue;

  String get revenueFormatted =>
      'Rp ${(revenue / 1000000000).toStringAsFixed(2)}M';
}

class TopAreaEntity {
  const TopAreaEntity({
    required this.area,
    required this.collected,
    required this.percentage,
  });
  final String area;
  final double collected;
  final int percentage;

  String get collectedFormatted =>
      'Rp ${(collected / 1000000000).toStringAsFixed(2)}M';
}

class DistrictDetailEntity {
  const DistrictDetailEntity({
    required this.id,
    required this.name,
    required this.target,
    required this.collected,
    required this.percentage,
    required this.status,
    required this.taxpayers,
    required this.properties,
    required this.trend,
    required this.description,
    required this.monthlyData,
    required this.propertyTypes,
    required this.topAreas,
  });

  final int id;
  final String name;
  final double target;
  final double collected;
  final int percentage;
  final String status; // 'excellent' | 'good' | 'warning' | 'poor'
  final int taxpayers;
  final int properties;
  final String trend;  // 'up' | 'down'
  final String description;
  final List<MonthlyDataEntity> monthlyData;
  final List<PropertyTypeEntity> propertyTypes;
  final List<TopAreaEntity> topAreas;

  String get collectedFormatted =>
      'Rp ${(collected / 1000000000).toStringAsFixed(2)}M';
  String get targetFormatted =>
      'Rp ${(target / 1000000000).toStringAsFixed(2)}M';
}
