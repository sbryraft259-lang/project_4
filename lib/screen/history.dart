import 'package:flutter/material.dart';
import '../models/history_model.dart';

class HistoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("History")),
      body: ListView.builder(
        itemCount: HistoryModel.history.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(HistoryModel.history[index]),
          );
        },
      ),
    );
  }
}