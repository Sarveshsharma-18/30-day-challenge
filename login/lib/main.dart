import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login/container/di.dart';
import 'package:login/feature/auth/presentation/auth_bloc.dart';
import 'package:login/feature/auth/presentation/login_page.dart';

void main() {
  setupDependencies();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<LoginBloc>(),
      child: const MaterialApp(home: LoginPage()),
    );
  }
}
