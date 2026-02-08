import 'package:dz27/cubit_task/counter_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ButtonsRow extends StatelessWidget {
  const ButtonsRow({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CounterCubit>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(onPressed: cubit.decrement, icon: const Icon(Icons.remove)),
        IconButton(onPressed: cubit.increment, icon: const Icon(Icons.add)),
        TextButton(onPressed: cubit.clear, child: const Text('Clear')),
      ],
    );
  }
}
