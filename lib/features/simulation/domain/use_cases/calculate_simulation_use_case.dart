import 'package:dashboard_pad/features/simulation/domain/entities/simulation_result_entity.dart';
import 'package:dashboard_pad/features/dashboard/domain/repositories/dashboard_repository.dart';

class CalculateSimulationUseCase {
  const CalculateSimulationUseCase();

  TaxSimulationResultEntity call({
    required List<SpptRowEntity> spptRows,
    required double newTaxRate,
  }) {
    double totalNjkp = 0;
    double currentRevenue = 0;

    for (final row in spptRows) {
      totalNjkp += row.njkpSppt;
      currentRevenue += row.pbbYgHarusDibayarSppt;
    }

    final estimatedNewRevenue = totalNjkp * (newTaxRate / 100);
    final additionalRevenue = estimatedNewRevenue - currentRevenue;

    return TaxSimulationResultEntity(
      totalNjkp: totalNjkp,
      currentRevenue: currentRevenue,
      estimatedNewRevenue: estimatedNewRevenue,
      additionalRevenue: additionalRevenue,
      newTaxRate: newTaxRate,
    );
  }
}
