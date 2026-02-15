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
      title: "John Doe's Calculator", // Title of the app
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.indigoAccent,
      ),
      home: const CalculatorPage(title: "John Doe"), // Replace with student's name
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
  String display = ''; // Stores the current display text
  String result = '0'; // Stores the current result

  // Handles button presses
  void buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == 'C') {
        result = '0'; // Clears the current input to zero
      } else if (buttonText == 'R') {
        result = '0'; // Reset the calculator to its initial state
        display = ''; // Clear the display
      } else if (buttonText == '=') {
        try {
          // Use the expressions package to evaluate the mathematical expression
          final expression = Expression.parse(result);
          final evaluator = const ExpressionEvaluator();
          final evalResult = evaluator.eval(expression, {});
          result = evalResult.toString();
        } catch (e) {
          result = 'Error'; // Handle any evaluation errors
        }
      } else {
        if (result == '0') result = ''; // Remove leading zero
        result += buttonText; // Append the pressed button to the result
      }
      display = result; // Update the display
    });
  }

  // Creates a calculator button widget
  Widget calculatorButton(String buttonText, Color buttonColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: ElevatedButton(
        onPressed: () => buttonPressed(buttonText),
        child: Text(buttonText, style: TextStyle(fontSize: 24)),
        style: OutlinedButton.styleFrom(
            backgroundColor: buttonColor,
            padding: EdgeInsets.symmetric(vertical: 24, horizontal: 34)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text(widget.title)), // Display student's name
      ),
      body: Column(
        children: <Widget>[
          // Display area for the calculator
          Container(
            color: Colors.black87, // Dark background for contrast
            width: double.infinity, // Full width
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  display,
                  style: TextStyle(
                    fontSize: 24, // Increased font size
                    fontWeight: FontWeight.bold,
                    color: Colors.white, // White text for contrast
                  ),
                ),
              ],
            ),
          ),
          // Calculator buttons
          Expanded(
            child: Column(
              children: [
                Row(
                  children: [
                    calculatorButton('7', Colors.white),
                    calculatorButton('8', Colors.white),
                    calculatorButton('9', Colors.white),
                    calculatorButton('/', Colors.orange)
                  ],
                ),
                Row(
                  children: [
                    calculatorButton('4', Colors.white),
                    calculatorButton('5', Colors.white),
                    calculatorButton('6', Colors.white),
                    calculatorButton('*', Colors.orange)
                  ],
                ),
                Row(
                  children: [
                    calculatorButton('1', Colors.white),
                    calculatorButton('2', Colors.white),
                    calculatorButton('3', Colors.white),
                    calculatorButton('-', Colors.orange)
                  ],
                ),
                Row(
                  children: [
                    calculatorButton('0', Colors.white),
                    calculatorButton('C', Colors.grey), // Clear the current input
                    calculatorButton('=', Colors.greenAccent),
                    calculatorButton('+', Colors.orange)
                  ],
                ),
                Row(
                  children: [
                    calculatorButton('R', Colors.orange), // Reset the calculator
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}