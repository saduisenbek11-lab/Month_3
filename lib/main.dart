import 'package:flutter/material.dart';
import 'Home/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 22, 77, 108)),
      ),
      home: const MyHomePage(title: 'Мои задачи '),
    );
  }
  }
class Task{
  String name ;
  bool isDone ;
  Task({required this.name, this.isDone = false});
}