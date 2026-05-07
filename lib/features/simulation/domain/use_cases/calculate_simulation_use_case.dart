import 'package:dashboard_pad/features/simulation/domain/entities/simulation_result_entity.dart';

class CalculateSimulationUseCase {
  const CalculateSimulationUseCase();

  static const double _baseRevenue = 30500000000; // 30.5 Miliar

  SimulationResultEntity call(double percentage) {
    final additionalRevenue = _baseRevenue * (percentage / 100);
    final newTotalRevenue = _baseRevenue + additionalRevenue;

    return SimulationResultEntity(
      baseRevenue: _baseRevenue,
      percentage: percentage,
      additionalRevenue: additionalRevenue,
      newTotalRevenue: newTotalRevenue,
    );
  }
}
