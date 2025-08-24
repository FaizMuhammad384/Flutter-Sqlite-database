import 'package:flutter/material.dart';
import 'package:flutter_sqlite/screens/add_student_data_screen.dart';
// import 'package:fluttertoast/fluttertoast.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Sqlite',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        appBarTheme: AppBarTheme(
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
          centerTitle: true,
          backgroundColor: Colors.deepPurple,
        ),
      ),
      // builder: FToastBuilder(),
      home: AddStudentDataScreen(),
    );
  }
}

