import 'package:counter/counter_Event.dart';
import 'package:counter/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterState(0)) {
    on<CounterIncriment>((event, emit) {
      emit(CounterState(state.count + 1));
    });
  }
}
