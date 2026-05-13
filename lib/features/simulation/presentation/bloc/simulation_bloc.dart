import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dashboard_pad/features/simulation/domain/use_cases/calculate_simulation_use_case.dart';
import 'package:dashboard_pad/features/simulation/presentation/bloc/simulation_event_state.dart';
import 'package:dashboard_pad/features/dashboard/domain/repositories/dashboard_repository.dart';

class SimulationBloc extends Bloc<SimulationEvent, SimulationState> {
  SimulationBloc({
    required CalculateSimulationUseCase calculateSimulationUseCase,
    required DashboardRepository repository,
  })  : _calculateSimulation = calculateSimulationUseCase,
        _repository = repository,
        super(const SimulationState()) {
    on<SimulationStarted>(_onStarted);
    on<SimulationPercentageChanged>(_onPercentageChanged);
    on<SimulationCalculateRequested>(_onCalculateRequested);
    on<SimulationAccordionToggled>(_onAccordionToggled);
  }

  final CalculateSimulationUseCase _calculateSimulation;
  final DashboardRepository _repository;
  
  List<SpptRowEntity> _spptRows = [];
  Timer? _debounce;

  Future<void> _onStarted(
    SimulationStarted event,
    Emitter<SimulationState> emit,
  ) async {
    emit(state.copyWith(status: SimulationStatus.loading));
    try {
      // Ambil tahun pajak saat ini, misal 2025
      _spptRows = await _repository.getPaidSpptRows(2025);
      
      // Initial calculation (default: 0.1% atau dari state)
      final cleanString = state.percentageString.replaceAll(',', '.');
      final percentage = double.tryParse(cleanString) ?? 0.0;
      
      final result = _calculateSimulation(
        spptRows: _spptRows,
        newTaxRate: percentage,
      );

      emit(state.copyWith(
        status: SimulationStatus.success,
        result: result,
      ));
    } catch (e) {
      emit(state.copyWith(status: SimulationStatus.failure));
    }
  }

  void _onPercentageChanged(
    SimulationPercentageChanged event,
    Emitter<SimulationState> emit,
  ) {
    emit(state.copyWith(percentageString: event.percentageString));
    
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      add(SimulationCalculateRequested(event.percentageString));
    });
  }

  void _onCalculateRequested(
    SimulationCalculateRequested event,
    Emitter<SimulationState> emit,
  ) {
    if (state.status != SimulationStatus.success) return;

    final cleanString = event.percentageString.replaceAll(',', '.');
    final percentage = double.tryParse(cleanString) ?? 0.0;
    
    final result = _calculateSimulation(
      spptRows: _spptRows,
      newTaxRate: percentage,
    );

    emit(state.copyWith(result: result));
  }

  void _onAccordionToggled(
    SimulationAccordionToggled event,
    Emitter<SimulationState> emit,
  ) {
    emit(state.copyWith(isAccordionOpen: !state.isAccordionOpen));
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
