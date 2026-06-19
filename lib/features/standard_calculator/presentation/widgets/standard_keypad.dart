import 'package:flutter/material.dart';
import 'package:smart_calculator/core/widgets/calculator/calculator_button.dart';

typedef StandardKeyCallback = void Function(String value);

class StandardKeypad extends StatelessWidget {
  const StandardKeypad({
    super.key,
    required this.onDigit,
    required this.onOperator,
    required this.onDecimal,
    required this.onPercent,
    required this.onClear,
    required this.onBackspace,
    required this.onEquals,
    this.accentColor,
  });

  final ValueChanged<String> onDigit;
  final ValueChanged<String> onOperator;
  final VoidCallback onDecimal;
  final VoidCallback onPercent;
  final VoidCallback onClear;
  final VoidCallback onBackspace;
  final VoidCallback onEquals;
  final Color? accentColor;

  static const _buttonSpacing = 12.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = 4;
        final spacing = _buttonSpacing * (columns - 1);
        final buttonWidth = (constraints.maxWidth - spacing) / columns;
        final buttonHeight = (buttonWidth * 0.72).clamp(52.0, 80.0);

        Widget row(List<Widget> children) {
          return Row(
            children: [
              for (var index = 0; index < children.length; index++) ...[
                if (index > 0) const SizedBox(width: _buttonSpacing),
                children[index],
              ],
            ],
          );
        }

        Widget sized(Widget child, {int flex = 1}) {
          return SizedBox(
            width: buttonWidth * flex + _buttonSpacing * (flex - 1),
            height: buttonHeight,
            child: child,
          );
        }

        return Column(
          children: [
            row([
              sized(_action('C', onClear)),
              sized(CalculatorButton(
                icon: Icons.backspace_outlined,
                type: CalculatorButtonType.action,
                accentColor: accentColor,
                onPressed: onBackspace,
                label: '',
              )),
              sized(_operator('%', onPercent)),
              sized(_operator('÷', () => onOperator('÷'))),
            ]),
            const SizedBox(height: _buttonSpacing),
            row([
              sized(_digit('7')),
              sized(_digit('8')),
              sized(_digit('9')),
              sized(_operator('×', () => onOperator('×'))),
            ]),
            const SizedBox(height: _buttonSpacing),
            row([
              sized(_digit('4')),
              sized(_digit('5')),
              sized(_digit('6')),
              sized(_operator('-', () => onOperator('-'))),
            ]),
            const SizedBox(height: _buttonSpacing),
            row([
              sized(_digit('1')),
              sized(_digit('2')),
              sized(_digit('3')),
              sized(_operator('+', () => onOperator('+'))),
            ]),
            const SizedBox(height: _buttonSpacing),
            row([
              sized(
                CalculatorButton(
                  label: '0',
                  accentColor: accentColor,
                  onPressed: () => onDigit('0'),
                ),
                flex: 2,
              ),
              sized(CalculatorButton(
                label: '.',
                accentColor: accentColor,
                onPressed: onDecimal,
              )),
              sized(CalculatorButton(
                label: '=',
                type: CalculatorButtonType.equals,
                accentColor: accentColor,
                onPressed: onEquals,
              )),
            ]),
          ],
        );
      },
    );
  }

  CalculatorButton _digit(String value) {
    return CalculatorButton(
      label: value,
      accentColor: accentColor,
      onPressed: () => onDigit(value),
    );
  }

  CalculatorButton _operator(String value, VoidCallback onPressed) {
    return CalculatorButton(
      label: value,
      type: CalculatorButtonType.operator,
      accentColor: accentColor,
      onPressed: onPressed,
    );
  }

  CalculatorButton _action(String value, VoidCallback onPressed) {
    return CalculatorButton(
      label: value,
      type: CalculatorButtonType.action,
      accentColor: accentColor,
      onPressed: onPressed,
    );
  }
}
