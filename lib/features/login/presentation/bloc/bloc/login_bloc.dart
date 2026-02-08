import 'package:bloc/bloc.dart';
import 'package:dz27/features/login/presentation/bloc/bloc/login_state.dart';
import 'package:dz27/features/login/presentation/data/auth_repository.dart';
import 'package:meta/meta.dart';

part 'login_event.dart';


class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc(this._authRepository) : super(const LoginState()) {
    on<LoginEmailChanged>((event, emit) {
      emit(state.copyWith(email: event.email));
    });

    on<LoginPasswordChanged>((event, emit) {
      emit(state.copyWith(password: event.password));
    });

    on<LoginSubmitted>((event, emit) async {
      if (!state.isValid) return;

      emit(state.copyWith(status: LoginStatus.loading));

      try {
        await _authRepository.login(
          email: state.email,
          password: state.password,
        );

        emit(state.copyWith(status: LoginStatus.success));
      } catch (e) {
        emit(
          state.copyWith(
            status: LoginStatus.failure,
            errorMessage: e.toString(),
          ),
        );
      }
    });
  }

  final AuthRepository _authRepository;
}

