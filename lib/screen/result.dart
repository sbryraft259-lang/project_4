import 'package:flutter/material.dart';
import 'package:pro/services/calcuator_services.dart';
import '../models/history_model.dart';


class ResultScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final expression = ModalRoute.of(context)!.settings.arguments as String;
    final result = CalculatorService.calculate(expression);

    HistoryModel.history.add("$expression = $result");

    return Scaffold(
      appBar: AppBar(title: Text("Result")),
      body: Center(
        child: Text(
          "$expression = $result",
          style: TextStyle(fontSize: 30),
        ),
      ),
    );
  }
}