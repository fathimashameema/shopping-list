import 'package:flutter/material.dart';
import 'package:shopping_list/screens/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Shopping List',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueAccent,
          brightness: Brightness.dark,
          surface: const Color.fromARGB(255, 22, 101, 237),
        ),
        scaffoldBackgroundColor: const Color.fromARGB(255, 20, 20, 20),
      ),
      home: const HomePage(),
    );
  }
}
