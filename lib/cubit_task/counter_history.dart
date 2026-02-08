import 'package:dz27/cubit_task/counter_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HistoryList extends StatelessWidget {
  const HistoryList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<CounterCubit, CounterState, List<String>>(
      selector: (state) => state.history,
      builder: (_, history) {
        if (history.isEmpty) {
          return const Center(child: Text('No history'));
        }

        return ListView.builder(
          itemCount: history.length,
          itemBuilder: (_, i) => ListTile(
            title: Text(history[i]),
          ),
        );
      },
    );
  }
}
