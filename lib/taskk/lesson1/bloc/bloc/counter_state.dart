part of 'counter_bloc.dart';

@immutable
sealed class CounterState {}

final class CounterInitial extends CounterState{
}

final class CounterLoadInProgress extends CounterState{}

final class CounterLoadingSuccess extends CounterState{
  final int count;
  CounterLoadingSuccess(this.count);
}

final class CounterLoadInFailure extends CounterState{}