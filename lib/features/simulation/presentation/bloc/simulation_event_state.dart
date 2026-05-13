import 'package:equatable/equatable.dart';
import 'package:dashboard_pad/features/simulation/domain/entities/simulation_result_entity.dart';


// ── Events ────────────────────────────────────────────────────────────────────

abstract class SimulationEvent extends Equatable {
  const SimulationEvent();
  @override
  List<Object?> get props => [];
}

class SimulationStarted extends SimulationEvent {
  const SimulationStarted();
}

class SimulationPercentageChanged extends SimulationEvent {
  const SimulationPercentageChanged(this.percentageString);
  final String percentageString;

  @override
  List<Object?> get props => [percentageString];
}

class SimulationCalculateRequested extends SimulationEvent {
  const SimulationCalculateRequested(this.percentageString);
  final String percentageString;

  @override
  List<Object?> get props => [percentageString];
}

class SimulationAccordionToggled extends SimulationEvent {
  const SimulationAccordionToggled();
}

// ── States ────────────────────────────────────────────────────────────────────

enum SimulationStatus { loading, success, failure }

class SimulationState extends Equatable {
  const SimulationState({
    this.status = SimulationStatus.loading,
    this.percentageString = '0.1',
    this.result,
    this.isAccordionOpen = false,
  });

  final SimulationStatus status;
  final String percentageString;
  final TaxSimulationResultEntity? result;
  final bool isAccordionOpen;

  SimulationState copyWith({
    SimulationStatus? status,
    String? percentageString,
    TaxSimulationResultEntity? result,
    bool? isAccordionOpen,
  }) {
    return SimulationState(
      status: status ?? this.status,
      percentageString: percentageString ?? this.percentageString,
      result: result ?? this.result,
      isAccordionOpen: isAccordionOpen ?? this.isAccordionOpen,
    );
  }

  @override
  List<Object?> get props => [status, percentageString, result, isAccordionOpen];
}
