import 'package:math_expressions/math_expressions.dart';

class CalculatorService {
  static String calculate(String exp) {
    try {
      exp = exp.replaceAll('×', '*').replaceAll('÷', '/');

      Parser p = Parser();
      Expression expression = p.parse(exp);

      ContextModel cm = ContextModel();
      double result = expression.evaluate(EvaluationType.REAL, cm);

      return result.toString();
    } catch (e) {
      return "Error";
    }
  }
}