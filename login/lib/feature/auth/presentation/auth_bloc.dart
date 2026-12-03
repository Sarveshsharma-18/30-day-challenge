import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login/feature/auth/domain/login_usecase.dart';
import 'package:login/feature/auth/domain/user.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginRequested extends AuthEvent {
  final String username;
  final String password;
  LoginRequested({required this.username, required this.password});

  @override
  List<Object?> get props => [username, password];
}

class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class Authloading extends AuthState {}

class AuthSuccess extends AuthState {
  final User user;
  AuthSuccess(this.user);
  @override
  List<Object?> get props => [user];
}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
}

class LoginBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUsecase usecase;
  LoginBloc(this.usecase) : super(AuthInitial()) {
    on<LoginRequested>((event, emit) async {
      emit(Authloading());

      try {
        final user = await usecase.call(event.username, event.password);
        emit(AuthSuccess(user));
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });
  }
}
