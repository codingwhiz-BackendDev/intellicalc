import '../../../../core/constants/app_constants.dart';

/// Calculator state entity
class CalculatorState {
  final String expression;
  final String? liveResult;
  final String? error;
  final double? memoryValue;
  final bool isScientificMode;
  final AngleMode angleMode;

  const CalculatorState({
    this.expression = '',
    this.liveResult,
    this.error,
    this.memoryValue,
    this.isScientificMode = false,
    this.angleMode = AngleMode.degrees,
  });

  CalculatorState copyWith({
    String? expression,
    String? liveResult,
    String? error,
    double? memoryValue,
    bool? isScientificMode,
    AngleMode? angleMode,
  }) {
    return CalculatorState(
      expression: expression ?? this.expression,
      liveResult: liveResult ?? this.liveResult,
      error: error ?? this.error,
      memoryValue: memoryValue ?? this.memoryValue,
      isScientificMode: isScientificMode ?? this.isScientificMode,
      angleMode: angleMode ?? this.angleMode,
    );
  }

  bool get hasError => error != null;
  bool get hasExpression => expression.isNotEmpty;
  bool get hasLiveResult => liveResult != null;
}
