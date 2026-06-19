import 'package:smart_calculator/features/standard_calculator/domain/expression_evaluator.dart';
import 'package:smart_calculator/features/standard_calculator/domain/standard_calculator_state.dart';

class StandardCalculatorEngine {
  StandardCalculatorState _state = StandardCalculatorState.initial;

  StandardCalculatorState get state => _state;

  void inputDigit(String digit) {
    if (_state.isError) return;

    if (_state.awaitingOperand) {
      _state = StandardCalculatorState(
        expression: digit,
        display: digit,
        liveResult: null,
      );
      return;
    }

    final lastNumber = ExpressionEvaluator.lastNumberToken(_state.expression);
    final isStartingNumber = lastNumber.isEmpty ||
        ExpressionEvaluator.endsWithOperator(_state.expression);

    String nextExpression;
    if (_state.expression.isEmpty) {
      nextExpression = digit;
    } else if (isStartingNumber) {
      nextExpression = '${_state.expression}$digit';
    } else {
      nextExpression = _replaceLastNumber(_state.expression, lastNumber + digit);
    }

    _commit(
      expression: nextExpression,
      display: ExpressionEvaluator.lastNumberToken(nextExpression),
    );
  }

  void inputDecimal() {
    if (_state.isError) return;

    if (_state.awaitingOperand) {
      _state = const StandardCalculatorState(
        expression: '0.',
        display: '0.',
      );
      return;
    }

    final lastNumber = ExpressionEvaluator.lastNumberToken(_state.expression);
    final isStartingNumber = lastNumber.isEmpty ||
        ExpressionEvaluator.endsWithOperator(_state.expression);

    if (!isStartingNumber && lastNumber.contains('.')) {
      return;
    }

    final nextNumber = isStartingNumber
        ? (lastNumber.isEmpty ? '0.' : '${lastNumber}0.')
        : '$lastNumber.';

    final nextExpression = isStartingNumber && lastNumber.isEmpty
        ? (_state.expression.isEmpty ? '0.' : '${_state.expression}0.')
        : _replaceLastNumber(_state.expression, nextNumber);

    _commit(
      expression: nextExpression,
      display: ExpressionEvaluator.lastNumberToken(nextExpression),
    );
  }

  void inputOperator(String operator) {
    if (_state.isError) return;

    if (_state.awaitingOperand) {
      final nextExpression = '${_state.display}$operator';
      _commit(
        expression: nextExpression,
        display: _state.display,
        awaitingOperand: false,
      );
      return;
    }

    if (_state.expression.isEmpty) {
      if (_state.display == '0') return;
      _commit(
        expression: '${_state.display}$operator',
        display: _state.display,
        awaitingOperand: false,
      );
      return;
    }

    if (ExpressionEvaluator.endsWithOperator(_state.expression)) {
      _commit(
        expression:
            _state.expression.substring(0, _state.expression.length - 1) +
                operator,
        display: _state.display,
        awaitingOperand: false,
      );
      return;
    }

    _commit(
      expression: '${_state.expression}$operator',
      display: _state.display,
      awaitingOperand: false,
    );
  }

  void inputPercent() {
    if (_state.isError || _state.expression.isEmpty) return;

    final lastOperatorIndex = _lastOperatorIndex(_state.expression);
    if (lastOperatorIndex == -1) {
      final value = double.tryParse(_state.expression);
      if (value == null) {
        _setError();
        return;
      }
      final result = _formatNumber(value / 100);
      _commit(expression: result, display: result);
      return;
    }

    final operator = _state.expression[lastOperatorIndex];
    final leftPart = _state.expression.substring(0, lastOperatorIndex);
    final rightPart = _state.expression.substring(lastOperatorIndex + 1);

    if (rightPart.isEmpty) return;

    final rightValue = double.tryParse(rightPart);
    if (rightValue == null) {
      _setError();
      return;
    }

    final reference = ExpressionEvaluator.tryEvaluate(leftPart) ?? 0;
    final transformedRight = switch (operator) {
      '+' || '-' => reference * rightValue / 100,
      '×' || '÷' => rightValue / 100,
      _ => rightValue,
    };

    final nextExpression =
        '$leftPart$operator${_formatNumber(transformedRight)}';
    _commit(
      expression: nextExpression,
      display: _formatNumber(transformedRight),
    );
  }

  void equals() {
    if (_state.isError) return;

    final expression = _state.expression.isEmpty
        ? _state.display
        : _state.expression;

    if (ExpressionEvaluator.endsWithOperator(expression)) {
      _setError();
      return;
    }

    final result = ExpressionEvaluator.tryEvaluate(expression);
    if (result == null) {
      _setError();
      return;
    }

    final formatted = _formatNumber(result);
    _state = StandardCalculatorState(
      expression: formatted,
      display: formatted,
      awaitingOperand: true,
    );
  }

  void clear() {
    _state = StandardCalculatorState.initial;
  }

  void backspace() {
    if (_state.isError) {
      clear();
      return;
    }

    if (_state.awaitingOperand) {
      clear();
      return;
    }

    if (_state.expression.isEmpty) {
      _state = StandardCalculatorState.initial;
      return;
    }

    final nextExpression =
        _state.expression.substring(0, _state.expression.length - 1);

    if (nextExpression.isEmpty) {
      _state = StandardCalculatorState.initial;
      return;
    }

    if (ExpressionEvaluator.endsWithOperator(nextExpression)) {
      _commit(
        expression: nextExpression,
        display: _formatNumber(
          ExpressionEvaluator.tryEvaluate(
                nextExpression.substring(0, nextExpression.length - 1),
              ) ??
              0,
        ),
        awaitingOperand: false,
      );
      return;
    }

    final display = ExpressionEvaluator.lastNumberToken(nextExpression);
    _commit(
      expression: nextExpression,
      display: display.isEmpty ? '0' : display,
      awaitingOperand: false,
    );
  }

  void _commit({
    required String expression,
    required String display,
    bool awaitingOperand = false,
  }) {
    _state = StandardCalculatorState(
      expression: expression,
      display: display,
      liveResult: _computeLiveResult(expression),
      awaitingOperand: awaitingOperand,
    );
  }

  String? _computeLiveResult(String expression) {
    if (expression.isEmpty ||
        ExpressionEvaluator.endsWithOperator(expression) ||
        expression.endsWith('.')) {
      return null;
    }

    final result = ExpressionEvaluator.tryEvaluate(expression);
    if (result == null) return null;

    final formatted = _formatNumber(result);
    if (formatted == ExpressionEvaluator.lastNumberToken(expression)) {
      return null;
    }

    return formatted;
  }

  void _setError() {
    _state = const StandardCalculatorState(
      display: 'Error',
      isError: true,
    );
  }

  int _lastOperatorIndex(String expression) {
    for (var index = expression.length - 1; index >= 0; index--) {
      if ('+-×÷'.contains(expression[index])) {
        return index;
      }
    }
    return -1;
  }

  String _replaceLastNumber(String expression, String replacement) {
    final lastNumber = ExpressionEvaluator.lastNumberToken(expression);
    if (lastNumber.isEmpty) return expression + replacement;
    return expression.substring(0, expression.length - lastNumber.length) +
        replacement;
  }

  static String _formatNumber(double value) {
    if (value.isNaN || value.isInfinite) return 'Error';

    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }

    final formatted = value.toStringAsFixed(10).replaceAll(RegExp(r'0+$'), '');
    return formatted.endsWith('.') ? formatted.substring(0, formatted.length - 1) : formatted;
  }
}
