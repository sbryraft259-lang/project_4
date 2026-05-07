import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String input = "";

  void onClick(String value) {
    setState(() {
      if (value == "=") {
        Navigator.pushNamed(context, "/result", arguments: input);
      } else if (value == "C") {
        input = "";
      } else {
        input += value;
      }
    });
  }

  Widget btn(String t) => Expanded(
    child: ElevatedButton(
      onPressed: () => onClick(t),
      child: Text(t),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calculator")),
      body: Column(
        children: [
          Expanded(child: Align(alignment: Alignment.bottomRight, child: Text(input, style: TextStyle(fontSize: 30)))),
          Column(
            children: [
              Row(children: ["7","8","9","/"].map(btn).toList()),
              Row(children: ["4","5","6","*"].map(btn).toList()),
              Row(children: ["1","2","3","-"].map(btn).toList()),
              Row(children: ["0","C","=","+"].map(btn).toList()),
            ],
          )
        ],
      ),
    );
  }
}