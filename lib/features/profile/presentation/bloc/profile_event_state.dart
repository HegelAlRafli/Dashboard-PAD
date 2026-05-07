import 'package:equatable/equatable.dart';
import 'package:dashboard_pad/features/profile/domain/entities/profile_entity.dart';

// ── Events ────────────────────────────────────────────────────────────────────

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();
  @override
  List<Object?> get props => [];
}

class ProfileFetchRequested extends ProfileEvent {
  const ProfileFetchRequested();
}

// ── States ────────────────────────────────────────────────────────────────────

class ProfileState extends Equatable {
  const ProfileState({
    this.profile,
    this.isLoading = false,
    this.error,
  });

  final ProfileEntity? profile;
  final bool isLoading;
  final String? error;

  ProfileState copyWith({
    ProfileEntity? profile,
    bool? isLoading,
    String? error,
  }) {
    return ProfileState(
      profile: profile ?? this.profile,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [profile, isLoading, error];
}
