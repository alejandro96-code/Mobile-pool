import 'package:math_expressions/math_expressions.dart';

const _digits = ['1', '2', '3', '4', '5', '6', '7', '8', '9'];
const _operators = ['+', '-', '*', '/'];

String append(String current, String label) {
  // Lo que hay después del último operador: "9/0" -> "0", "9/" -> ""
  final lastNumber = current.split(RegExp(r'[-+*/]')).last;

  // Al empezar con "-", sustituye al 0 inicial
  if (current == '0' && label == '-') return '-';

  if (_operators.contains(label)) {
    // La expresión sin los operadores del final: "5*-" -> "5"
    final base = current.replaceFirst(RegExp(r'[-+*/]+$'), '');
    final trailing = current.length - base.length;

    // Solo hay un "-" inicial: no hay número al que aplicar el operador
    if (base.isEmpty) return current;
    // El "-" se añade como signo del número siguiente: "5*" -> "5*-"
    if (label == '-') return trailing < 2 ? '$current-' : current;
    // Los demás sustituyen a lo que hubiera: "5+" + "*" -> "5*"
    return base + label;
  }

  if (lastNumber == '0') {
    // No acumular ceros: "9/0" + "0" se queda igual
    if (label == '0' || label == '00') return current;
    // Sustituir el cero: "9/0" + "2" -> "9/2"
    if (_digits.contains(label)) {
      return current.substring(0, current.length - 1) + label;
    }
  }

  // "9/" + "00" -> "9/0"
  if (lastNumber.isEmpty && label == '00') return '${current}0';

  if (label == '.') {
    // Un número solo puede tener un punto
    if (lastNumber.contains('.')) return current;
    // Un punto justo después de un operador se escribe como "0."
    if (_operators.contains(current[current.length - 1])) return '${current}0.';
  }

  return current + label;
}

String deleteLast(String current) {
  return current.length <= 1 ? '0' : current.substring(0, current.length - 1);
}

String _format(double value) {
  if (value == 0) return '0'; // evita mostrar "-0"
  final text = double.parse(value.toStringAsPrecision(15)).toString();
  return text.endsWith('.0') ? text.substring(0, text.length - 2) : text;
}

const _divisionByZeroError = 'Error: Cannot be divided by 0';
const _notAnOperationError = 'Error: Not an operation';

// Un "/" seguido de un cero: "/0", "/-0", "/0.00" (pero no "/0.5")
final _divisionByZero = RegExp(r'/[-+]*0+(\.0*)?(?![\d.])');

String calculate(String expression) {
  try {
    final parsed = GrammarParser().parse(expression);
    final result = RealEvaluator().evaluate(parsed).toDouble();
    if (_divisionByZero.hasMatch(expression)) return _divisionByZeroError;
    // Resultado demasiado grande para un double
    if (!result.isFinite) return 'Error';
    return _format(result);
  } catch (_) {
    // El parser no entiende la expresión: "3+", "5."
    return _notAnOperationError;
  }
}
