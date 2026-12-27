import 'package:math_expressions/math_expressions.dart';

//Digits and operators Arrays
const _digits = ['1', '2', '3', '4', '5', '6', '7', '8', '9'];
const _operators = ['+', '-', '*', '/'];

/*
  append: returns the new expression after pressing a button

  Expression is '0' and press '-': start a negative number

  Pressing a operator:
    if we have only a '-' in expresion: = we will ignore all operator (need numbers)                           
    if we use '-' before other operator = add '-' (max 2 operators in a row)
    in other circustance = replace the last operator for current operator

  last number is '0':
    pressing '0' or '00' = do not repeat zeros
    pressing '1-9'= replace the zero

  Pressing '00' after an operator = write only one zero

  Pressing '.':
    if the number has a point = ignore it
    after an operator = write '0.'

*/
String append(String current, String label) {

  final lastNumber = current.split(RegExp(r'[-+*/]')).last;

  if (current == '0' && label == '-') return '-';

  if (_operators.contains(label)) {
    final base = current.replaceFirst(RegExp(r'[-+*/]+$'), '');
    final trailing = current.length - base.length;

    if (base.isEmpty) return current;
    if (label == '-') return trailing < 2 ? '$current-' : current;
    return base + label;
  }

  if (lastNumber == '0') {
    if (label == '0' || label == '00') return current;
    if (_digits.contains(label)) {
      return current.substring(0, current.length - 1) + label;
    }
  }

  if (lastNumber.isEmpty && label == '00') return '${current}0';

  if (label == '.') {
    if (lastNumber.contains('.')) return current;
    if (_operators.contains(current[current.length - 1])) return '${current}0.';
  }
  return current + label;
}

//Delete the last number if not a 0
String deleteLast(String current) {
  return current.length <= 1 ? '0' : current.substring(0, current.length - 1);
}

/*
3 formats of result:
  -0 = 0;
  toStringAsPrecision(15) for round decimals
  if result finish in .0 eliminate '.2'
*/
String _format(double value) {
  if (value == 0) return '0'; // evita mostrar "-0"
  final text = double.parse(value.toStringAsPrecision(15)).toString();
  return text.endsWith('.0') ? text.substring(0, text.length - 2) : text;
}

/*
  calculate funtion is used when click '='
  GrammarParser to trasform expresion to math expresion
  RealEvaluator to calculate a math expresion
  if result is not Finite = 'Error'
  return the result or 'Error' if we can or not to do expresión
*/
String calculate(String expression) {
  try {
    final parsed = GrammarParser().parse(expression);
    final result = RealEvaluator().evaluate(parsed).toDouble();
    if (!result.isFinite) return 'Error';
    return _format(result);
  } catch (_) {
    return 'Error';
  }
}
