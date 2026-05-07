import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import 'package:pro/models/history_model.dart';
import 'dart:math';

class ScientificScreen extends StatefulWidget {
  @override
  State<ScientificScreen> createState() => _ScientificScreenState();
}

class _ScientificScreenState extends State<ScientificScreen> {
  String input = "";
  String result = "0";


  String fixBrackets(String exp) {
    int open = "(".allMatches(exp).length;
    int close = ")".allMatches(exp).length;

    for (int i = 0; i < open - close; i++) {
      exp += ")";
    }
    return exp;
  }
void calculate() {
  try {
    String exp = input
        .replaceAll('×', '*')
        .replaceAll('÷', '/')
        .replaceAll('π', '3.141592653589793')
        .replaceAll('√', 'sqrt');

    exp = exp.replaceAllMapped(
      RegExp(r'sin\(([^)]+)\)'),
      (match) => 'sin((${match[1]}) * 3.141592653589793 / 180)',
    );

    exp = exp.replaceAllMapped(
      RegExp(r'cos\(([^)]+)\)'),
      (match) => 'cos((${match[1]}) * 3.141592653589793 / 180)',
    );

    exp = exp.replaceAllMapped(
      RegExp(r'tan\(([^)]+)\)'),
      (match) => 'tan((${match[1]}) * 3.141592653589793 / 180)',
    );

    exp = fixBrackets(exp);

    Parser p = Parser();
    Expression expression = p.parse(exp);
    ContextModel cm = ContextModel();

    double res = expression.evaluate(EvaluationType.REAL, cm);

    setState(() {
      result = res.toString();
      HistoryModel.history.add("$input = $result");
    });
  } catch (e) {
    setState(() {
      result = "Error";
    });
  }
}


  void onClick(String value) {
    setState(() {
      if (value == "C") {
        input = "";
        result = "0";
      } else if (value == "=") {
        calculate();
      } else if (value == "⌫") {
        if (input.isNotEmpty) {
          input = input.substring(0, input.length - 1);
        }
      } else {
        input += value;
      }
    });
  }

  Widget btn(String text) {
    return Expanded(
      child: ElevatedButton(
        onPressed: () => onClick(text),
        child: Text(text, style: TextStyle(fontSize: 18)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Scientific Calculator")),

      body: Column(
        children: [
          // 📟 input
          Expanded(
            child: Container(
              padding: EdgeInsets.all(20),
              alignment: Alignment.bottomRight,
              child: Text(input, style: TextStyle(fontSize: 26)),
            ),
          ),

          // 📊 result
          Container(
            padding: EdgeInsets.all(20),
            alignment: Alignment.bottomRight,
            child: Text(
              result,
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
          ),

          Divider(),

          // 🔢 buttons
          Column(
            children: [
              Row(children: ["sin(", "cos(", "tan(", "log("].map(btn).toList()),
              Row(children: ["√(", "^", "π", "⌫"].map(btn).toList()),
              Row(children: ["(", ")", "C", "÷"].map(btn).toList()),
              Row(children: ["7", "8", "9", "×"].map(btn).toList()),
              Row(children: ["4", "5", "6", "-"].map(btn).toList()),
              Row(children: ["1", "2", "3", "+"].map(btn).toList()),
              Row(children: ["0", ".", "="].map(btn).toList()),
            ],
          ),
        ],
      ),
    );
  }
}
