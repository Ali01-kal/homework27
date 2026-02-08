import 'package:dz27/cubit_task/counter_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterText extends StatelessWidget {
  const CounterText({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<CounterCubit, CounterState, int>(
      selector: (state) => state.counter,
      builder: (_, counter) {
        return Text(
          counter.toString(),
          style: const TextStyle(fontSize: 40),
        );
      },
    );
  }
}
