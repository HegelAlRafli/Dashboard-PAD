import 'package:equatable/equatable.dart';
import 'package:dashboard_pad/features/simulation/domain/entities/simulation_result_entity.dart';

// ── Events ────────────────────────────────────────────────────────────────────

abstract class SimulationEvent extends Equatable {
  const SimulationEvent();
  @override
  List<Object?> get props => [];
}

class SimulationPercentageChanged extends SimulationEvent {
  const SimulationPercentageChanged(this.percentageString);
  final String percentageString;

  @override
  List<Object?> get props => [percentageString];
}

class SimulationAccordionToggled extends SimulationEvent {
  const SimulationAccordionToggled();
}

// ── States ────────────────────────────────────────────────────────────────────

class SimulationState extends Equatable {
  const SimulationState({
    this.percentageString = '',
    this.result,
    this.isAccordionOpen = false,
  });

  final String percentageString;
  final SimulationResultEntity? result;
  final bool isAccordionOpen;

  SimulationState copyWith({
    String? percentageString,
    SimulationResultEntity? result,
    bool? isAccordionOpen,
  }) {
    return SimulationState(
      percentageString: percentageString ?? this.percentageString,
      result: result ?? this.result,
      isAccordionOpen: isAccordionOpen ?? this.isAccordionOpen,
    );
  }

  @override
  List<Object?> get props => [percentageString, result, isAccordionOpen];
}
