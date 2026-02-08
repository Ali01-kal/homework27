import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'counter_event.dart';
part 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  int _count = 0;
  CounterBloc() : super(CounterInitial()) {
    on<CounterIncrementedPressed>(_onIncrement);
  }

  void _onIncrement(
      CounterIncrementedPressed event,
      Emitter <CounterState> emit,
    ) {
      emit(CounterLoadInProgress());

      _count++;

      emit(CounterLoadingSuccess(_count));
  }
}
