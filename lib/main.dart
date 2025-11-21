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
          seedColor: const Color.fromARGB(255, 128, 79, 207),
          brightness: Brightness.dark,
          surface: Color.fromARGB(255, 38, 13, 82),
        ),
        scaffoldBackgroundColor: const Color.fromARGB(255, 20, 20, 20),
      ),
      home: const HomePage(),
    );
  }
}
