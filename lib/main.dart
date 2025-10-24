import 'package:flutter/material.dart';

void main() {
  runApp(const SimpleCalculatorApp());
}

class SimpleCalculatorApp extends StatelessWidget {
  const SimpleCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Máy tính bỏ túi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _input = "";
  String _result = "0";

  void _onButtonPressed(String value) {
    setState(() {
      if (value == "C") {
        _input = "";
        _result = "0";
      } else if (value == "=") {
        try {
          double res = _evaluate(_input);
          if (res.isNaN || res.isInfinite) {
            _result = "Lỗi";
          } else {
            _result = res.toString();
            _input = _result; 
          }
        } catch (e) {
          _result = "Lỗi";
        }
      } else {
        _input += value;
      }
    });
  }

  double _evaluate(String expr) {
    expr = expr.replaceAll('×', '*').replaceAll('÷', '/');
    try {
      final operators = ['+', '-', '*', '/'];
      for (var op in operators) {
        if (expr.contains(op)) {
          var parts = expr.split(op);
          if (parts.length != 2) return double.nan;
          var a = double.tryParse(parts[0]) ?? double.nan;
          var b = double.tryParse(parts[1]) ?? double.nan;
          switch (op) {
            case '+':
              return a + b;
            case '-':
              return a - b;
            case '*':
              return a * b;
            case '/':
              return b != 0 ? a / b : double.nan;
          }
        }
      }
      return double.parse(expr);
    } catch (_) {
      return double.nan;
    }
  }

  Widget _buildButton(String text, {Color? color}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          onPressed: () => _onButtonPressed(text),
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Colors.blue.shade100,
            padding: const EdgeInsets.symmetric(vertical: 20),
          ),
          child: Text(
            text,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Máy tính bỏ túi")),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _input,
                    style: const TextStyle(fontSize: 32),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _result,
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Column(
            children: [
              Row(children: [
                _buildButton("7"),
                _buildButton("8"),
                _buildButton("9"),
                _buildButton("÷", color: Colors.orange)
              ]),
              Row(children: [
                _buildButton("4"),
                _buildButton("5"),
                _buildButton("6"),
                _buildButton("×", color: Colors.orange)
              ]),
              Row(children: [
                _buildButton("1"),
                _buildButton("2"),
                _buildButton("3"),
                _buildButton("-", color: Colors.orange)
              ]),
              Row(children: [
                _buildButton("0"),
                _buildButton("C", color: Colors.redAccent),
                _buildButton("=", color: Colors.green),
                _buildButton("+", color: Colors.orange)
              ]),
            ],
          ),
        ],
      ),
    );
  }
}
