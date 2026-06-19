import 'package:flutter_test/flutter_test.dart';
import 'package:smart_calculator/features/standard_calculator/domain/expression_evaluator.dart';
import 'package:smart_calculator/features/standard_calculator/domain/standard_calculator_engine.dart';

void main() {
  group('ExpressionEvaluator', () {
    test('respects multiplication and division precedence', () {
      expect(ExpressionEvaluator.evaluate('12+5×3'), 27);
      expect(ExpressionEvaluator.evaluate('20÷4+3'), 8);
    });

    test('throws on division by zero', () {
      expect(
        () => ExpressionEvaluator.evaluate('8÷0'),
        throwsA(isA<FormatException>()),
      );
    });
  });

  group('StandardCalculatorEngine', () {
    late StandardCalculatorEngine engine;

    setUp(() {
      engine = StandardCalculatorEngine();
    });

    test('performs chained calculations after equals', () {
      engine.inputDigit('5');
      engine.inputOperator('+');
      engine.inputDigit('3');
      engine.equals();

      expect(engine.state.display, '8');
      expect(engine.state.awaitingOperand, isTrue);

      engine.inputOperator('+');
      engine.inputDigit('2');
      engine.equals();

      expect(engine.state.display, '10');
    });

    test('starts a new number after equals when digit is pressed', () {
      engine.inputDigit('9');
      engine.equals();
      engine.inputDigit('2');

      expect(engine.state.expression, '2');
      expect(engine.state.display, '2');
    });

    test('applies percentage for addition expressions', () {
      engine.inputDigit('2');
      engine.inputDigit('0');
      engine.inputDigit('0');
      engine.inputOperator('+');
      engine.inputDigit('1');
      engine.inputDigit('0');
      engine.inputPercent();

      expect(engine.state.expression, '200+20');
      engine.equals();
      expect(engine.state.display, '220');
    });

    test('handles invalid expressions gracefully', () {
      engine.inputDigit('8');
      engine.inputOperator('÷');
      engine.inputDigit('0');
      engine.equals();

      expect(engine.state.isError, isTrue);
      expect(engine.state.display, 'Error');

      engine.clear();
      expect(engine.state.display, '0');
      expect(engine.state.isError, isFalse);
    });

    test('supports decimal input', () {
      engine.inputDigit('3');
      engine.inputDecimal();
      engine.inputDigit('5');
      engine.inputOperator('+');
      engine.inputDigit('1');
      engine.inputDecimal();
      engine.inputDigit('5');
      engine.equals();

      expect(engine.state.display, '5');
    });
  });
}
