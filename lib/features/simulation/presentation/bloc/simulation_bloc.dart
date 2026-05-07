import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dashboard_pad/features/simulation/domain/use_cases/calculate_simulation_use_case.dart';
import 'package:dashboard_pad/features/simulation/presentation/bloc/simulation_event_state.dart';

class SimulationBloc extends Bloc<SimulationEvent, SimulationState> {
  SimulationBloc({
    required CalculateSimulationUseCase calculateSimulationUseCase,
  })  : _calculateSimulation = calculateSimulationUseCase,
        super(SimulationState(
          // Inisialisasi awal dengan persentase 0
          result: calculateSimulationUseCase(0.0),
        )) {
    on<SimulationPercentageChanged>(_onPercentageChanged);
    on<SimulationAccordionToggled>(_onAccordionToggled);
  }

  final CalculateSimulationUseCase _calculateSimulation;

  void _onPercentageChanged(
    SimulationPercentageChanged event,
    Emitter<SimulationState> emit,
  ) {
    // Ganti koma dengan titik untuk parsing
    final cleanString = event.percentageString.replaceAll(',', '.');
    final percentage = double.tryParse(cleanString) ?? 0.0;
    
    final result = _calculateSimulation(percentage);

    emit(state.copyWith(
      percentageString: event.percentageString,
      result: result,
    ));
  }

  void _onAccordionToggled(
    SimulationAccordionToggled event,
    Emitter<SimulationState> emit,
  ) {
    emit(state.copyWith(isAccordionOpen: !state.isAccordionOpen));
  }
}
