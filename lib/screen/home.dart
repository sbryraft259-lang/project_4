import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final Function(bool) toggleTheme;
  final bool isDark;

  HomeScreen({
    required this.toggleTheme,
    required this.isDark,
  });

  Widget buildButton(BuildContext context, String text, String route) {
    return ElevatedButton(
      onPressed: () => Navigator.pushNamed(context, route),
      child: Text(text),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            buildButton(context, "Calculator", "/calc"),
            buildButton(context, "History", "/history"), 
            buildButton(context, "Scientific Calc", "/scientific"),            
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  "/settings",
                );
              },
              child: Text("Settings"),
            ),
          ],
        ),
      ),
    );
  }
}