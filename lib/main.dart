import 'package:calculator/View/calculator_view.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'kalkulator',
      debugShowCheckedModeBanner: false,
      home: CalculatorView(),
    );
  }

}
