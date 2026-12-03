import 'package:counter_app/bloc/login_event.dart';
import 'package:counter_app/bloc/login_state.dart';
import 'package:counter_app/repository/login_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginRepository repository;
  LoginBloc(this.repository) : super(LoginInitial()) {
    on<LoginRequested>((event, emit) async {
      emit(LoginLoading());

      try {
        final result = await repository.requestLogin(
          event.username,
          event.password,
        );

        if (result == true) {
          emit(LoginLoaded(result));
        }
      } catch (e) {
        emit(LoginError(e.toString()));
      }
    });
  }
}
