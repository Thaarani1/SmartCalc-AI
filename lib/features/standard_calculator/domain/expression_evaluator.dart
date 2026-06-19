class ExpressionEvaluator {
  static const _operators = {'+', '-', '×', '÷'};

  /// Evaluates [expression] or returns null when it cannot be evaluated yet.
  static double? tryEvaluate(String expression) {
    if (expression.trim().isEmpty) return null;

    try {
      return evaluate(expression);
    } on FormatException {
      return null;
    }
  }

  /// Evaluates [expression] and throws [FormatException] on invalid input.
  static double evaluate(String expression) {
    final tokens = _tokenize(expression);
    if (tokens.isEmpty) {
      throw const FormatException('Empty expression');
    }

    if (tokens.length == 1 && tokens.first is double) {
      return tokens.first as double;
    }

    final values = <double>[];
    final operators = <String>[];

    for (final token in tokens) {
      if (token is double) {
        values.add(token);
      } else if (token is String) {
        operators.add(token);
      }
    }

    if (values.length != operators.length + 1) {
      throw const FormatException('Invalid expression');
    }

    final workingValues = List<double>.from(values);
    final workingOperators = List<String>.from(operators);

    _resolvePass(workingValues, workingOperators, {'×', '÷'});
    _resolvePass(workingValues, workingOperators, {'+', '-'});

    if (workingOperators.isNotEmpty || workingValues.length != 1) {
      throw const FormatException('Invalid expression');
    }

    return workingValues.first;
  }

  static bool endsWithOperator(String expression) {
    if (expression.isEmpty) return false;
    return _operators.contains(expression[expression.length - 1]);
  }

  static bool endsWithDecimal(String expression) {
    if (expression.isEmpty) return false;
    final lastNumber = _lastNumberToken(expression);
    return lastNumber.contains('.') && !lastNumber.endsWith('.');
  }

  static String lastNumberToken(String expression) {
    return _lastNumberToken(expression);
  }

  static List<dynamic> _tokenize(String expression) {
    final normalized = expression.replaceAll('−', '-');
    final tokens = <dynamic>[];
    final buffer = StringBuffer();
    var index = 0;

    while (index < normalized.length) {
      final char = normalized[index];

      if (char == ' ') {
        index++;
        continue;
      }

      if (_operators.contains(char)) {
        _flushNumber(buffer, tokens);
        tokens.add(char);
        index++;
        continue;
      }

      if ((char.codeUnitAt(0) >= 48 && char.codeUnitAt(0) <= 57) || char == '.') {
        buffer.write(char);
        index++;
        continue;
      }

      throw FormatException('Invalid character: $char');
    }

    _flushNumber(buffer, tokens);
    return tokens;
  }

  static void _flushNumber(StringBuffer buffer, List<dynamic> tokens) {
    if (buffer.isEmpty) return;

    final value = buffer.toString();
    if (value == '.' || value.endsWith('.')) {
      throw const FormatException('Incomplete decimal');
    }

    tokens.add(double.parse(value));
    buffer.clear();
  }

  static String _lastNumberToken(String expression) {
    final match = RegExp(r'[\d.]+$').firstMatch(expression.trim());
    return match?.group(0) ?? '';
  }

  static void _resolvePass(
    List<double> values,
    List<String> operators,
    Set<String> operatorSet,
  ) {
    var index = 0;
    while (index < operators.length) {
      final operator = operators[index];
      if (!operatorSet.contains(operator)) {
        index++;
        continue;
      }

      final left = values[index];
      final right = values[index + 1];
      final result = _applyOperator(left, right, operator);

      values
        ..removeAt(index + 1)
        ..[index] = result;
      operators.removeAt(index);
    }
  }

  static double _applyOperator(double left, double right, String operator) {
    switch (operator) {
      case '+':
        return left + right;
      case '-':
        return left - right;
      case '×':
        return left * right;
      case '÷':
        if (right == 0) {
          throw const FormatException('Division by zero');
        }
        return left / right;
      default:
        throw FormatException('Unknown operator: $operator');
    }
  }
}
