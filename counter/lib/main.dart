import 'package:counter/counter_Event.dart';
import 'package:counter/counter_bloc.dart';
import 'package:counter/counter_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(MyCounterApp());
}

class MyCounterApp extends StatelessWidget {
  const MyCounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterBloc(),
      child: MaterialApp(
        home: Builder(
          builder: (context) {
            return Scaffold(
              body: BlocBuilder<CounterBloc, CounterState>(
                builder: (context, state) {
                  return Center(child: Text(state.count.toString()));
                },
              ),
              floatingActionButton: FloatingActionButton(
                onPressed: () {
                  context.read<CounterBloc>().add(CounterIncriment());
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
