import 'package:flutter/material.dart';
import 'dart:io';
import 'package:desktop_window/desktop_window.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (Platform.isLinux) {
    // Sets the specific mobile-like window size for Ubuntu
    await DesktopWindow.setWindowSize(const Size(400, 750));
    await DesktopWindow.setMinWindowSize(const Size(380, 700));
  }
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF17171C),
      ),
      home: const CalculatorHome(), // This name must match the class below
    );
  }
}

// 1. THE WIDGET CLASS
class CalculatorHome extends StatefulWidget {
  const CalculatorHome({super.key});

  @override
  State<CalculatorHome> createState() => _CalculatorHomeState();
}

// 2. THE STATE CLASS (Where the logic and buildButton live)
class _CalculatorHomeState extends State<CalculatorHome> {
  String _output = "0";
  double num1 = 0;
  double num2 = 0;
  String operand = "";

  void buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == "AC") {
        _output = "0";
        num1 = 0;
        num2 = 0;
        operand = "";
      } else if (["+", "-", "/", "X"].contains(buttonText)) {
        num1 = double.parse(_output);
        operand = buttonText;
        _output = "0";
      } else if (buttonText == "=") {
        num2 = double.parse(_output);
        if (operand == "+") _output = (num1 + num2).toString();
        if (operand == "-") _output = (num1 - num2).toString();
        if (operand == "X") _output = (num1 * num2).toString();
        if (operand == "/") _output = (num1 / num2).toString();
        
        if(_output.endsWith(".0")) _output = _output.substring(0, _output.length - 2);
        
        num1 = 0;
        num2 = 0;
        operand = "";
      } else {
        _output = _output == "0" ? buttonText : _output + buttonText;
      }
    });
  }

  // This method MUST be inside _CalculatorHomeState
  Widget buildButton(String buttonText, {Color? color, Color? textColor}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: InkWell(
          onTap: () => buttonPressed(buttonText),
          borderRadius: BorderRadius.circular(20),
          child: Container(
            height: 70,
            decoration: BoxDecoration(
              color: color ?? const Color(0xFF2E2F3E),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                buttonText,
                style: TextStyle(
                  fontSize: 24.0, 
                  fontWeight: FontWeight.bold, 
                  color: textColor ?? Colors.white
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Expanded(
              flex: 2,
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.all(24.0),
                child: SingleChildScrollView(
                  reverse: true,
                  scrollDirection: Axis.horizontal,
                  child: Text(
                    _output,
                    style: const TextStyle(fontSize: 80.0, fontWeight: FontWeight.w300),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 5,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Color(0xFF23242B),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(children: [
                      buildButton("AC", color: const Color(0xFF4E505F)),
                      buildButton("+/-", color: const Color(0xFF4E505F)),
                      buildButton("%", color: const Color(0xFF4E505F)),
                      buildButton("/", color: Colors.orange),
                    ]),
                    Row(children: [
                      buildButton("7"), buildButton("8"), buildButton("9"),
                      buildButton("X", color: Colors.orange),
                    ]),
                    Row(children: [
                      buildButton("4"), buildButton("5"), buildButton("6"),
                      buildButton("-", color: Colors.orange),
                    ]),
                    Row(children: [
                      buildButton("1"), buildButton("2"), buildButton("3"),
                      buildButton("+", color: Colors.orange),
                    ]),
                    Row(children: [
                      buildButton("0"), buildButton("."),
                      buildButton("=", color: Colors.orange),
                    ]),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}