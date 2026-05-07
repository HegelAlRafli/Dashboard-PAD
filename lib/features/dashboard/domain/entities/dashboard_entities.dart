// Data statis dashboard — diganti dengan entity dari API nanti.

class MonthlyRevenueEntity {
  const MonthlyRevenueEntity({
    required this.month,
    required this.revenue,
    required this.target,
  });
  final String month;
  final double revenue;
  final double target;
}

class DistrictPerformanceEntity {
  const DistrictPerformanceEntity({
    required this.name,
    required this.percentage,
    required this.status,
  });
  final String name;
  final int percentage;
  final DistrictStatus status;
}

enum DistrictStatus { excellent, good, warning, poor }
