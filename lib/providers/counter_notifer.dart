

import 'package:flutter_riverpod/flutter_riverpod.dart';

class CounterNotifer extends Notifier<int> {
  @override
  int build() {
    return 0;
  }
    void increment(){
      if(state<25){
      
      state++;}
    } 
    void decrement(){
      if (state>0){

      state--;}
    }

  }
final counterProvider =
NotifierProvider<CounterNotifer,int>(CounterNotifer.new);