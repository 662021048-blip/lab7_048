import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lab7_048/pages/firstpage.dart';
import 'package:lab7_048/providers/theme_notifer.dart';

void main() {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final theme =ref.watch(themeProvider);
    return MaterialApp(
      title: 'Flutter Demo',
      themeMode: theme,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
darkTheme: ThemeData.dark(),
      home: const Firstpage(),
    );
  }
}

