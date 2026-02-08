import 'package:dz27/features/login/presentation/bloc/bloc/login_bloc.dart';
import 'package:dz27/features/login/presentation/data/auth_repository.dart';
import 'package:dz27/features/login/presentation/ui/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
    RepositoryProvider(
      create: (_) => AuthRepository(),
      child: BlocProvider(
        create: (context) => LoginBloc(
          context.read<AuthRepository>(),
        ),
        child: const MaterialApp(
          debugShowCheckedModeBanner: false,
          home: LoginPage(),
        ),
      ),
    ),
  );
}
