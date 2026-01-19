import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app_using_api/controller/todo_controller.dart';
import 'package:todo_app_using_api/views/todoscreen.dart';

void main() {
  runApp(ChangeNotifierProvider(create: (_) => TodoController(), child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Home(),debugShowCheckedModeBanner: false,
    );
  }
}
