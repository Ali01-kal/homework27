import 'package:dz27/features/login/presentation/bloc/bloc/login_bloc.dart';
import 'package:dz27/features/login/presentation/bloc/bloc/login_state.dart';
import 'package:dz27/features/login/presentation/ui/email_field.dart';
import 'package:dz27/features/login/presentation/ui/login_button.dart';
import 'package:dz27/features/login/presentation/ui/password_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc, LoginState>(
      listenWhen: (prev, curr) =>
          prev.status != curr.status,
      listener: (context, state) {
        if (state.status == LoginStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage!)),
          );
        }

        if (state.status == LoginStatus.success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Успешный вход')),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Login'),centerTitle: true,),
        body: const Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              EmailField(),
              SizedBox(height: 12),
              PasswordField(),
              SizedBox(height: 20),
              LoginButton(),
            ],
          ),
        ),
      ),
    );
  }
}
