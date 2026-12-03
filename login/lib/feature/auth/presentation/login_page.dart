import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:login/feature/auth/presentation/auth_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController uname = TextEditingController();
  final TextEditingController pass = TextEditingController();
  final formKey = GlobalKey<FormState>();
  void handleLogin() {
    if (formKey.currentState!.validate()) {
      context.read<LoginBloc>().add(
        LoginRequested(username: uname.text, password: pass.text),
      );
    }
  }

  @override
  void dispose() {
    uname.dispose();
    pass.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(controller: uname),
              TextFormField(controller: pass),
              BlocConsumer<LoginBloc, AuthState>(
                listener: (context, state) {
                  if (state is AuthSuccess) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text('Login Success')));
                  }

                  if (state is AuthError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Login Error ${state.message}')),
                    );
                  }
                },
                builder: (context, state) {
                  return ElevatedButton(
                    onPressed: state is Authloading ? null : handleLogin,
                    child: state is Authloading
                        ? CircularProgressIndicator()
                        : Text('Login'),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
