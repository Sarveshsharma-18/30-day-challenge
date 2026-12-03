import 'package:clean_login/container/di.dart';
import 'package:clean_login/features/auth/presentation/auth_bloc.dart';
import 'package:clean_login/features/auth/presentation/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  setupDependencies();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthBloc>(),
      child: MaterialApp(home: LoginScreen()),
    );
  }
}
