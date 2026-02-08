import 'package:dz27/cubit_task/counter_button.dart';
import 'package:dz27/cubit_task/counter_history.dart';
import 'package:dz27/cubit_task/counter_state.dart';
import 'package:dz27/cubit_task/counter_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterCubit(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Cubit Counter'),
        centerTitle: true,
      ),
        body: Column(
          children: const [
            SizedBox(height: 20),
            CounterText(),
            ButtonsRow(),
            Expanded(child: HistoryList()),
          ],
        ),
      ),
    );
  }
}
