import 'package:flutter_bloc/flutter_bloc.dart';

class CounterState {
  final int counter;
  final List<String> history;

  CounterState(this.counter, this.history);
}

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterState(0, []));

  void increment() {
    final history = List<String>.from(state.history)
      ..insert(0, '+1');

    if (history.length > 10) history.removeLast();

    emit(CounterState(state.counter + 1, history));
  }

  void decrement() {
    final history = List<String>.from(state.history)
      ..insert(0, '-1');

    if (history.length > 10) history.removeLast();

    emit(CounterState(state.counter - 1, history));
  }

  void clear() {
    emit(CounterState(0, []));
  }
}
