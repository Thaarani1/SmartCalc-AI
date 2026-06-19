class StandardCalculatorState {
  const StandardCalculatorState({
    this.expression = '',
    this.display = '0',
    this.liveResult,
    this.isError = false,
    this.awaitingOperand = false,
  });

  /// Full expression being built, e.g. "12 + 5 × 3".
  final String expression;

  /// Primary value shown in the large display.
  final String display;

  /// Live preview of the result while the expression is valid.
  final String? liveResult;

  /// Whether the calculator is in an error state.
  final bool isError;

  /// After equals, the next digit starts a new calculation.
  final bool awaitingOperand;

  StandardCalculatorState copyWith({
    String? expression,
    String? display,
    String? liveResult,
    bool clearLiveResult = false,
    bool? isError,
    bool? awaitingOperand,
  }) {
    return StandardCalculatorState(
      expression: expression ?? this.expression,
      display: display ?? this.display,
      liveResult: clearLiveResult ? null : (liveResult ?? this.liveResult),
      isError: isError ?? this.isError,
      awaitingOperand: awaitingOperand ?? this.awaitingOperand,
    );
  }

  static const initial = StandardCalculatorState();
}
