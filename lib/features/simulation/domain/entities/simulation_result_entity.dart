import 'package:equatable/equatable.dart';

class SimulationResultEntity extends Equatable {
  const SimulationResultEntity({
    required this.baseRevenue,
    required this.percentage,
    required this.additionalRevenue,
    required this.newTotalRevenue,
  });

  final double baseRevenue;
  final double percentage;
  final double additionalRevenue;
  final double newTotalRevenue;

  @override
  List<Object?> get props => [baseRevenue, percentage, additionalRevenue, newTotalRevenue];
}
