import 'package:flutter/material.dart';
import 'package:smart_calculator/core/widgets/app_scaffold.dart';
import 'package:smart_calculator/core/widgets/calculator/calculator_display.dart';
import 'package:smart_calculator/features/standard_calculator/domain/standard_calculator_engine.dart';
import 'package:smart_calculator/features/standard_calculator/domain/standard_calculator_state.dart';
import 'package:smart_calculator/features/standard_calculator/presentation/widgets/standard_keypad.dart';

class StandardCalculatorScreen extends StatefulWidget {
  const StandardCalculatorScreen({super.key});

  static const accentColor = Color(0xFF1E88E5);

  @override
  State<StandardCalculatorScreen> createState() =>
      _StandardCalculatorScreenState();
}

class _StandardCalculatorScreenState extends State<StandardCalculatorScreen> {
  final StandardCalculatorEngine _engine = StandardCalculatorEngine();

  StandardCalculatorState get _state => _engine.state;

  void _refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final horizontalPadding = width >= 640 ? 24.0 : 16.0;

    return AppScaffold(
      title: 'Standard Calculator',
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              horizontalPadding,
              8,
              horizontalPadding,
              24,
            ),
            child: Column(
              children: [
                CalculatorDisplay(
                  expression: _state.expression,
                  display: _state.display,
                  liveResult: _state.liveResult,
                  isError: _state.isError,
                  accentColor: StandardCalculatorScreen.accentColor,
                ),
                const SizedBox(height: 24),
                Flexible(
  child: SingleChildScrollView(
    child: StandardKeypad(
      accentColor: StandardCalculatorScreen.accentColor,
      onDigit: (digit) {
        _engine.inputDigit(digit);
        _refresh();
      },
      onOperator: (operator) {
        _engine.inputOperator(operator);
        _refresh();
      },
      onDecimal: () {
        _engine.inputDecimal();
        _refresh();
      },
      onPercent: () {
        _engine.inputPercent();
        _refresh();
      },
      onClear: () {
        _engine.clear();
        _refresh();
      },
      onBackspace: () {
        _engine.backspace();
        _refresh();
      },
      onEquals: () {
        _engine.equals();
        _refresh();
      },
    ),
  ),
),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
