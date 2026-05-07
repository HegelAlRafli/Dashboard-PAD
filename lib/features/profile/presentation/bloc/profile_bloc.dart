import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dashboard_pad/features/profile/domain/use_cases/get_profile_use_case.dart';
import 'package:dashboard_pad/features/profile/presentation/bloc/profile_event_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc({
    required GetProfileUseCase getProfileUseCase,
  })  : _getProfile = getProfileUseCase,
        super(const ProfileState()) {
    on<ProfileFetchRequested>(_onFetchProfile);
  }

  final GetProfileUseCase _getProfile;

  Future<void> _onFetchProfile(
    ProfileFetchRequested event,
    Emitter<ProfileState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null));
    try {
      final profile = await _getProfile();
      emit(state.copyWith(isLoading: false, profile: profile));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
