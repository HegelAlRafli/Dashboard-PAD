import 'package:equatable/equatable.dart';
import 'package:dashboard_pad/features/operational/domain/entities/activity_detail_entity.dart';

// ── Events ────────────────────────────────────────────────────────────────────

abstract class ActivityDetailEvent extends Equatable {
  const ActivityDetailEvent();
  @override
  List<Object?> get props => [];
}

class ActivityDetailFetchRequested extends ActivityDetailEvent {
  const ActivityDetailFetchRequested(this.id);
  final int id;
  @override
  List<Object?> get props => [id];
}

// ── States ────────────────────────────────────────────────────────────────────

sealed class ActivityDetailState extends Equatable {
  const ActivityDetailState();
  @override
  List<Object?> get props => [];
}

class ActivityDetailInitial extends ActivityDetailState {
  const ActivityDetailInitial();
}

class ActivityDetailLoading extends ActivityDetailState {
  const ActivityDetailLoading();
}

class ActivityDetailLoaded extends ActivityDetailState {
  const ActivityDetailLoaded(this.detail);
  final ActivityDetailEntity detail;
  @override
  List<Object?> get props => [detail];
}

class ActivityDetailFailure extends ActivityDetailState {
  const ActivityDetailFailure(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
