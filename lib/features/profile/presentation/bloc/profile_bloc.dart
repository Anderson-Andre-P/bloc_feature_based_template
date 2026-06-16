import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_profile_usecase.dart';
import 'profile_event.dart';
import 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetProfileUseCase _getProfile;

  ProfileBloc(this._getProfile) : super(ProfileInitial()) {
    on<ProfileLoadRequested>(_onLoadRequested);
  }

  Future<void> _onLoadRequested(ProfileLoadRequested event, Emitter<ProfileState> emit) async {
    emit(ProfileLoading());
    final result = await _getProfile(event.userId);
    result.fold(
      (failure) => emit(ProfileError(failure.runtimeType.toString())),
      (user) => emit(ProfileLoaded(user)),
    );
  }
}
