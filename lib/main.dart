import 'package:flutter/material.dart';
import 'feathuer/on_boarding/view/on_board_view.dart';

void main() {
  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Task App',
      home: const SplashScreen(),
    );
  }
}
