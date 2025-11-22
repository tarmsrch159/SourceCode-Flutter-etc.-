
part of 'counter_cubit.dart';

@immutable
abstract class CounterState extends Equatable {
  const CounterState();

  @override
  List<Object?> get props => [];
}

@immutable
class InitialCounterState extends CounterState {
  const InitialCounterState();
}

@immutable
class CounterValue extends CounterState {
  final int count;

  const CounterValue(this.count);

  // Define the getter for 'count'
  // int get getCount => count;

  @override
  List<Object?> get props => [count];
}
