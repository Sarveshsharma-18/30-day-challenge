import 'package:counter_app/bloc/login_bloc.dart';
import 'package:counter_app/bloc/login_event.dart';
import 'package:counter_app/bloc/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

TextEditingController uname = TextEditingController();
TextEditingController pass = TextEditingController();

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextFormField(controller: uname),
          TextFormField(controller: pass),
          BlocConsumer<LoginBloc, LoginState>(
            listener: (context, state) {
              if (state is LoginLoaded) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text('Login Successfull')));
              }
              if (state is LoginError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Eror occured ${state.message}')),
                );
              }
            },
            builder: (context, state) {
              return Column(
                children: [
                  ElevatedButton(
                    onPressed: state is LoginLoading
                        ? () {}
                        : () {
                            context.read<LoginBloc>().add(
                              LoginRequested(
                                username: uname.text,
                                password: pass.text,
                              ),
                            );
                          },
                    child: state is LoginLoading
                        ? CircularProgressIndicator.adaptive()
                        : Text('Login'),
                  ),
                  if (state is LoginError) Text('Error${state.message}}'),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
