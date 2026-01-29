import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lab7_048/providers/counter_notifer.dart';
import 'package:lab7_048/providers/theme_notifer.dart';

class Firstpage extends ConsumerWidget {
  const Firstpage({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final counter = ref.watch(counterProvider);
    final themeMode =ref.watch(themeProvider);
    return Scaffold(
      appBar:AppBar(
        title: Text("first Page"),
        actions: [
          IconButton(onPressed: (){
          ref.read(themeProvider.notifier).toggleTheme();
          },
          icon:Icon(
            themeMode == ThemeMode.dark
            ? Icons.light_mode_outlined:Icons.dark_mode
            )
            )

        ],),    
          
      body: Center(child:Row(
       mainAxisAlignment: MainAxisAlignment.center, 
       children: [
        IconButton(onPressed:(){
          ref .read (counterProvider.notifier).decrement();
        }, icon: Icon(Icons.remove_circle,size: 32)),

       const SizedBox(width: 16),
        
        Text(counter.toString(), style: const TextStyle(fontSize:24 ),),

        
      const SizedBox(width: 16),

        
      
        IconButton(onPressed:(){
          ref .read (counterProvider.notifier).increment();
        }, icon: Icon(Icons.add_circle,size: 32)),
       ],
      ))
    );
  }
}