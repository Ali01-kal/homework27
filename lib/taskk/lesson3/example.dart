import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SimpleBloc extends Cubit<String> {
  SimpleBloc() : super('Привет!');

  void changeText() => emit('Текст изменился!');
}

class BlocListenerExample extends StatelessWidget {
  const BlocListenerExample({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SimpleBloc(),
      child: Scaffold(
        appBar: AppBar(title: const Text('BlocListener Demo')),
        body: BlocListener<SimpleBloc, String>(
          listener: (context, state) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state)));
          },
          child: Center(
            child: BlocBuilder<SimpleBloc, String>(
              builder: (context, state) {
                return ElevatedButton(
                  onPressed: () => context.read<SimpleBloc>().changeText(),
                  child: const Text('Change Text'),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
