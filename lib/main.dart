import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: CalculatorApp(),
    theme: ThemeData.dark(),
  ));
}

class CalculatorApp extends StatefulWidget {
  @override
  _CalculatorAppState createState() => _CalculatorAppState();
}

class _CalculatorAppState extends State<CalculatorApp> {
  String input = "";
  String output = "0";

  void onButtonClick(String value) {
    setState(() {
      if (value == "AC") {
        input = "";
        output = "0";
      } else if (value == "⌫") {
        if (input.isNotEmpty) {
          input = input.substring(0, input.length - 1);
        }
      } else if (value == "=") {
        try {
          String finalInput =
              input.replaceAll('×', '*').replaceAll('÷', '/');
          output = _calculate(finalInput);
        } catch (e) {
          output = "Error";
        }
      } else {
        input += value;
      }
    });
  }

  String _calculate(String expr) {
    List<String> tokens = [];
    String num = "";

    for (int i = 0; i < expr.length; i++) {
      if ("+-*/".contains(expr[i])) {
        tokens.add(num);
        tokens.add(expr[i]);
        num = "";
      } else {
        num += expr[i];
      }
    }
    tokens.add(num);

    double result = double.parse(tokens[0]);

    for (int i = 1; i < tokens.length; i += 2) {
      String op = tokens[i];
      double next = double.parse(tokens[i + 1]);

      if (op == "+") result += next;
      if (op == "-") result -= next;
      if (op == "*") result *= next;
      if (op == "/") result /= next;
    }

    return result.toString();
  }

  Widget button(String text, {bool isOperator = false}) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(6),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: EdgeInsets.all(24),
            backgroundColor:
                isOperator ? Colors.grey[800] : Colors.grey[900],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          onPressed: () => onButtonClick(text),
          child: Text(
            text,
            style: TextStyle(fontSize: 22, color: Colors.white),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(
          "Calculator",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          Container(
            alignment: Alignment.centerRight,
            padding: EdgeInsets.all(20),
            child: Text(
              input,
              style: TextStyle(fontSize: 28, color: Colors.grey),
            ),
          ),
          Container(
            alignment: Alignment.centerRight,
            padding: EdgeInsets.all(20),
            child: Text(
              output,
              style: TextStyle(fontSize: 48, color: Colors.white),
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Row(children: [
                  button("AC", isOperator: true),
                  button("⌫", isOperator: true),
                  button("÷", isOperator: true),
                  button("×", isOperator: true),
                ]),
                Row(children: [
                  button("7"),
                  button("8"),
                  button("9"),
                  button("-", isOperator: true),
                ]),
                Row(children: [
                  button("4"),
                  button("5"),
                  button("6"),
                  button("+", isOperator: true),
                ]),
                Row(children: [
                  button("1"),
                  button("2"),
                  button("3"),
                  button("=", isOperator: true),
                ]),
                Row(children: [
                  button("0"),
                  button("."),
                ]),
              ],
            ),
          )
        ],
      ),
    );
  }
}