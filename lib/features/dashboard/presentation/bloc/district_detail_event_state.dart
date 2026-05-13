import 'package:equatable/equatable.dart';
import 'package:dashboard_pad/features/dashboard/domain/entities/district_detail_entity.dart';

// ── Events ────────────────────────────────────────────────────────────────────

abstract class DistrictDetailEvent extends Equatable {
  const DistrictDetailEvent();
  @override
  List<Object?> get props => [];
}

class DistrictDetailFetchRequested extends DistrictDetailEvent {
  const DistrictDetailFetchRequested(this.compositeKey);
  final String compositeKey;
  @override
  List<Object?> get props => [compositeKey];
}

// ── States ────────────────────────────────────────────────────────────────────

sealed class DistrictDetailState extends Equatable {
  const DistrictDetailState();
  @override
  List<Object?> get props => [];
}

class DistrictDetailInitial extends DistrictDetailState {
  const DistrictDetailInitial();
}

class DistrictDetailLoading extends DistrictDetailState {
  const DistrictDetailLoading();
}

class DistrictDetailLoaded extends DistrictDetailState {
  const DistrictDetailLoaded(this.detail);
  final DistrictDetailEntity detail;
  @override
  List<Object?> get props => [detail];
}

class DistrictDetailFailure extends DistrictDetailState {
  const DistrictDetailFailure(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
