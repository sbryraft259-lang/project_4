import 'package:flutter/material.dart';
import 'package:pro/screen/calculator.dart';
import 'package:pro/screen/history.dart';
import 'package:pro/screen/home.dart';
import 'package:pro/screen/result.dart';
import 'package:pro/screen/scientific.dart';
import 'package:pro/screen/setting.dart';
import 'package:pro/screen/splash.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool isDark = true;

  void toggleTheme(bool value) {
    setState(() {
      isDark = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: isDark ? ThemeData.dark() : ThemeData.light(),

      initialRoute: "/",
      routes: {
        "/": (context) => SplashScreen(),
        "/home": (context) =>
            HomeScreen(toggleTheme: toggleTheme, isDark: isDark),
        "/calc": (context) => CalculatorScreen(),
        "/result": (context) => ResultScreen(),
        "/history": (context) => HistoryScreen(),
        "/scientific": (context)=>ScientificScreen(),

        "/settings": (context) =>
            SettingsScreen(toggleTheme: toggleTheme, isDark: isDark),
      },
    );
  }
}
