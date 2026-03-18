import 'package:flutter/material.dart';
import 'package:task_6/hello.dart';
import 'package:task_6/home.dart';
import 'package:task_6/login.dart';
import 'package:task_6/signup.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Home());
  }
}
