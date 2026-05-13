import 'package:equatable/equatable.dart';

class TaxSimulationResultEntity extends Equatable {
  const TaxSimulationResultEntity({
    required this.totalNjkp,
    required this.currentRevenue,
    required this.estimatedNewRevenue,
    required this.additionalRevenue,
    required this.newTaxRate,
  });

  final double totalNjkp;
  final double currentRevenue;
  final double estimatedNewRevenue;
  final double additionalRevenue;
  final double newTaxRate;

  @override
  List<Object?> get props => [
        totalNjkp,
        currentRevenue,
        estimatedNewRevenue,
        additionalRevenue,
        newTaxRate,
      ];
}
