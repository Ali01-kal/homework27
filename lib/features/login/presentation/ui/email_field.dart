import 'package:dz27/features/login/presentation/bloc/bloc/login_bloc.dart';
import 'package:dz27/features/login/presentation/bloc/bloc/login_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmailField extends StatelessWidget {
  const EmailField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      buildWhen: (p, c) => p.email != c.email,
      builder: (context, state) {
        return TextField(
          onChanged: (value) =>
              context.read<LoginBloc>().add(
                    LoginEmailChanged(value),
                  ),
          decoration: const InputDecoration(
            labelText: 'Email',
          ),
        );
      },
    );
  }
}
