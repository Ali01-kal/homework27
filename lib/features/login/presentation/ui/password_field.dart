import 'package:dz27/features/login/presentation/bloc/bloc/login_bloc.dart';
import 'package:dz27/features/login/presentation/bloc/bloc/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PasswordField extends StatelessWidget {
  const PasswordField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      buildWhen: (p, c) => p.password != c.password,
      builder: (context, state) {
        return TextField(
          obscureText: true,
          onChanged: (value) =>
              context.read<LoginBloc>().add(
                    LoginPasswordChanged(value),
                  ),
          decoration: const InputDecoration(
            labelText: 'Password',
          ),
        );
      },
    );
  }
}
