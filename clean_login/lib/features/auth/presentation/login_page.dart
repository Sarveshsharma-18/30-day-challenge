import 'package:clean_login/features/auth/presentation/auth_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _unameController = TextEditingController();
  final TextEditingController _passController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _passController.dispose();
    _unameController.dispose();
    super.dispose();
  }

  void handleLogin() {
    if (formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
        LoginRequested(
          username: _unameController.text,
          password: _passController.text,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formKey,
        child: Column(
          children: [
            TextFormField(controller: _unameController),
            TextFormField(controller: _passController),
            SizedBox(height: 10),
            BlocConsumer<AuthBloc, AuthState>(
              listener: (context, state) {
                if (state is AuthSuccess) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('Login Success')));
                }
                if (state is AuthError) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text('Login Error')));
                }
              },
              builder: (context, state) {
                return ElevatedButton(
                  onPressed: state is AuthLoading ? null : handleLogin,
                  child: state is AuthLoading
                      ? CircularProgressIndicator.adaptive()
                      : Text('Login'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
