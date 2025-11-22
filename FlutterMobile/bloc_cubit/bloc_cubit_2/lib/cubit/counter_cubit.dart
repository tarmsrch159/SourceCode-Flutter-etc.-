import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'counter_state.dart';

// counter_cubit.dart

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(const InitialCounterState());

  void increment() => emit(CounterValue(state.getCount + 1));
  void decrement() => emit(CounterValue(state.getCount - 1));

  void printCurrentCount() {
    print(state.getCount); // Access the counter value
  }
}
