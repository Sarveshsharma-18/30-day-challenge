// import 'package:equatable/equatable.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// import '../domain/login_usecase.dart';
// import '../domain/user.dart';

// // ---------------- EVENTS ----------------

// abstract class AuthEvent extends Equatable {
//   @override
//   List<Object?> get props => [];
// }

// class LoginRequested extends AuthEvent {
//   final String username;
//   final String password;

//   LoginRequested({required this.username, required this.password});

//   @override
//   List<Object?> get props => [username, password];
// }

// // ---------------- STATES ----------------

// abstract class AuthState extends Equatable {
//   @override
//   List<Object?> get props => [];
// }

// class AuthInitial extends AuthState {}

// class AuthLoading extends AuthState {}

// class AuthSuccess extends AuthState {
//   final User user;

//   AuthSuccess(this.user);

//   @override
//   List<Object?> get props => [user];
// }

// class AuthFailure extends AuthState {
//   final String message;

//   AuthFailure(this.message);

//   @override
//   List<Object?> get props => [message];
// }

// // ---------------- BLOC ----------------

// class AuthBloc extends Bloc<AuthEvent, AuthState> {
//   final LoginUseCase loginUseCase;

//   AuthBloc(this.loginUseCase) : super(AuthInitial()) {
//     // Listen for login request event
//     on<LoginRequested>((event, emit) async {
//       try {
//         // Show loading state
//         emit(AuthLoading());

//         // Execute login usecase
//         final user = await loginUseCase(event.username, event.password);

//         // Emit success state
//         emit(AuthSuccess(user));
//       } catch (e) {
//         // Emit failure state
//         emit(AuthFailure(e.toString().replaceFirst('Exception: ', '')));
//       }
//     });
//   }
// }

import 'package:clean_login/features/auth/domain/login_usecase.dart';
import 'package:clean_login/features/auth/domain/user.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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

abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final User user;
  AuthSuccess(this.user);
  @override
  List<Object?> get props => [user];
}

class AuthError extends AuthState {
  final String message;
  AuthError(this.message);
  @override
  List<Object?> get props => [message];
}

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  AuthBloc(this.loginUseCase) : super(AuthInitial()) {
    on<LoginRequested>((event, emit) async {
      try {
        emit(AuthLoading());
        final user = await loginUseCase(event.username, event.password);
        emit(AuthSuccess(user));
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });
  }
}
