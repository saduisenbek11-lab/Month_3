import 'package:flutter/material.dart';
import 'package:flutter_application_2_1/Home/home.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_2_1/Nastroyki/Themepracticeappstate.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Themepracticeappstate(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeState = Provider.of<Themepracticeappstate>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      themeMode: themeState.thememode,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorSchemeSeed: const Color.fromARGB(255, 7, 25, 35),
        scaffoldBackgroundColor: const Color.fromARGB(255, 255, 255, 255),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 255, 255, 255),
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color.fromARGB(255, 17, 21, 49),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 45, 42, 70),
        ),
      ),
      home: const MyHomePage(title: "Ваши задачи"),
    );
  }
}

class Task {
  final String name;
  final String title;
  bool isDone;
  Task({required this.name, this.isDone = false, required this.title});
}