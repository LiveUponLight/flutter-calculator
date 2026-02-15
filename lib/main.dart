import 'package:flutter/material.dart';
import 'package:expressions/expressions.dart'; // External package for expression evaluation

void main() {
  runApp(const MyApp());
}

// Root widget of the application
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "John Doe's Calculator",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.indigoAccent,
      ),
      home: const CalculatorPage(title: "John Doe"),
    );
  }
}

// Main calculator page
class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key, required this.title});

  final String title;

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String display = '';
  String result = '0';

  // Handles button presses
  void buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == 'C') {
        result = '0';
      } 
      else if (buttonText == 'R') {
        result = '0';
        display = '';
      } 
      else if (buttonText == '=') {
        try {
          final expression = Expression.parse(result);
          final evaluator = const ExpressionEvaluator();
          final evalResult = evaluator.eval(expression, {});
          result = evalResult.toString();
        } catch (e) {
          result = 'Error';
        }
      } 
      // NEW FEATURE: Square button
      else if (buttonText == 'x²') {
        try {
          final numValue = double.parse(result);
          final squared = numValue * numValue;

          result = (squared % 1 == 0)
              ? squared.toInt().toString()
              : squared.toString();
        } catch (e) {
          result = 'Error';
        }
      } 
      else {
        if (result == '0') result = '';
        result += buttonText;
      }

      display = result;
    });
  }

  // Creates a calculator button widget
  Widget calculatorButton(String buttonText, Color buttonColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: ElevatedButton(
        onPressed: () => buttonPressed(buttonText),
        child: Text(buttonText, style: const TextStyle(fontSize: 24)),
        style: OutlinedButton.styleFrom(
          backgroundColor: buttonColor,
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 34),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text(widget.title)),
      ),
      body: Column(
        children: <Widget>[
          // Display
          Container(
            color: Colors.black87,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  display,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),

          // Buttons
          Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    calculatorButton('7', Colors.white),
                    calculatorButton('8', Colors.white),
                    calculatorButton('9', Colors.white),
                    calculatorButton('/', Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    calculatorButton('4', Colors.white),
                    calculatorButton('5', Colors.white),
                    calculatorButton('6', Colors.white),
                    calculatorButton('*', Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    calculatorButton('1', Colors.white),
                    calculatorButton('2', Colors.white),
                    calculatorButton('3', Colors.white),
                    calculatorButton('-', Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    calculatorButton('0', Colors.white),
                    calculatorButton('C', Colors.grey),
                    calculatorButton('=', Colors.greenAccent),
                    calculatorButton('+', Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    calculatorButton('x²', Colors.lightBlueAccent), // NEW BUTTON
                    calculatorButton('R', Colors.orange),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
