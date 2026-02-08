import 'package:dz27/features/login/presentation/bloc/bloc/login_bloc.dart';
import 'package:dz27/features/login/presentation/bloc/bloc/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class LoginButton extends StatelessWidget {
  const LoginButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<LoginBloc, LoginState, bool>(
      selector: (state) =>
          state.status == LoginStatus.loading,
      builder: (context, isLoading) {
        return ElevatedButton(
          onPressed: isLoading
              ? null
              : () {
                  context
                      .read<LoginBloc>()
                      .add(LoginSubmitted());
                },
          child: isLoading
              ? const CircularProgressIndicator()
              : const Text('Login'),
        );
      },
    );
  }
}
