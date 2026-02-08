import 'package:dz27/task20/lesson1/bloc/bloc/counter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterUiPage extends StatelessWidget {
  const CounterUiPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<CounterBloc>();
    return Scaffold(
      appBar: AppBar(
        title: Text("Counter Page"),
        centerTitle: true,
      ),
      body: Center(
        child: BlocBuilder<CounterBloc ,CounterState>(
          builder:(context, state) {
            if(state is CounterInitial){
              
            }
        
            if(state is CounterLoadInProgress){
              return CircularProgressIndicator();
            }
        
            if(state is CounterLoadingSuccess){
              return Text('${state.count}', style: TextStyle(fontSize: 40));
            }
        
            if(state is CounterLoadInFailure){
              return const Text('Error', style: TextStyle(fontSize: 24, color: Colors.red));
            }
        
            else{
              return SizedBox.shrink();
            }
        
            
          },),
      ),
        floatingActionButton: FloatingActionButton(
        onPressed: () {
          bloc.add(CounterIncrementedPressed());
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}