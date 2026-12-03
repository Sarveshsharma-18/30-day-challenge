import 'package:counter_app/bloc/login_bloc.dart';
import 'package:counter_app/datasource/login_datasource.dart';
import 'package:counter_app/presentation/login_screen.dart';
import 'package:counter_app/repository/login_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginBloc(LoginRepository(LoginDatasource())),
      child: MaterialApp(home: LoginScreen()),
    );
  }
}
