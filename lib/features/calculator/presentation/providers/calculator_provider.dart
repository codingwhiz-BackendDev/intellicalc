import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/calculator_state.dart';
import '../../domain/services/calculator_engine.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/formatter.dart';
import '../../../../services/storage_service.dart';

/// Calculator state notifier
class CalculatorNotifier extends StateNotifier<CalculatorState> {
  CalculatorNotifier() : super(const CalculatorState()) {
    _initialize();
  }

  final CalculatorEngine _engine = CalculatorEngine();

  Future<void> _initialize() async {
    final settings = StorageService.instance.getSettings();
    state = state.copyWith(
      angleMode: settings.angleMode,
      memoryValue: StorageService.instance.getLatestMemoryValue(),
    );
  }

  /// Append a character to the expression
  void appendCharacter(String char) {
    final newExpression = state.expression + char;
    state = state.copyWith(expression: newExpression);
    _updateLiveResult();
  }

  /// Delete the last character
  void deleteCharacter() {
    if (state.expression.isEmpty) return;
    
    final newExpression = state.expression.substring(0, state.expression.length - 1);
    state = state.copyWith(
      expression: newExpression,
      error: null,
    );
    _updateLiveResult();
  }

  /// Clear the expression
  void clear() {
    state = state.copyWith(
      expression: '',
      liveResult: null,
      error: null,
    );
  }

  /// Clear everything (including error)
  void clearAll() {
    state = const CalculatorState(
      angleMode: state.angleMode,
      memoryValue: state.memoryValue,
    );
  }

  /// Evaluate the current expression
  void evaluate() {
    if (state.expression.isEmpty) return;

    final result = _engine.evaluate(state.expression);

    if (result.isSuccess && result.hasValue) {
      final formattedResult = Formatter.formatNumber(
        result.value!,
        decimalPlaces: AppConstants.defaultDecimalPlaces,
      );
      
      state = state.copyWith(
        liveResult: formattedResult,
        error: null,
      );
      
      // Save to history
      _saveToHistory(state.expression, formattedResult);
    } else {
      state = state.copyWith(
        error: result.error,
        suggestion: result.suggestion,
      );
    }
  }

  /// Toggle scientific mode
  void toggleScientificMode() {
    state = state.copyWith(
      isScientificMode: !state.isScientificMode,
    );
  }

  /// Set angle mode
  void setAngleMode(AngleMode mode) {
    state = state.copyWith(angleMode: mode);
    _engine.angleMode = mode;
    _updateLiveResult();
  }

  /// Memory operations
  void memoryClear() {
    // TODO: Clear memory storage
    state = state.copyWith(memoryValue: null);
  }

  void memoryRecall() {
    if (state.memoryValue == null) return;
    final valueStr = Formatter.formatNumber(state.memoryValue!);
    state = state.copyWith(expression: state.expression + valueStr);
    _updateLiveResult();
  }

  void memoryStore() {
    if (state.liveResult == null) return;
    final value = Formatter.parseNumber(state.liveResult!);
    if (value != null) {
      // TODO: Store in memory
      state = state.copyWith(memoryValue: value);
    }
  }

  void memoryAdd() {
    if (state.memoryValue == null || state.liveResult == null) return;
    final value = Formatter.parseNumber(state.liveResult!);
    if (value != null) {
      final newValue = state.memoryValue! + value;
      state = state.copyWith(memoryValue: newValue);
    }
  }

  void memorySubtract() {
    if (state.memoryValue == null || state.liveResult == null) return;
    final value = Formatter.parseNumber(state.liveResult!);
    if (value != null) {
      final newValue = state.memoryValue! - value;
      state = state.copyWith(memoryValue: newValue);
    }
  }

  /// Solve equation
  void solveEquation(String equation) {
    final result = _engine.solveEquation(equation);
    if (result.isSuccess && result.hasValue) {
      final formattedResult = Formatter.formatNumber(result.value!);
      state = state.copyWith(
        expression: equation,
        liveResult: formattedResult,
        error: null,
      );
      _saveToHistory(equation, formattedResult);
    } else {
      state = state.copyWith(
        error: result.error,
      );
    }
  }

  /// Calculate percentage
  void calculatePercentage(String expression) {
    final result = _engine.calculatePercentage(expression);
    if (result.isSuccess && result.hasValue) {
      final formattedResult = Formatter.formatNumber(result.value!);
      state = state.copyWith(
        expression: expression,
        liveResult: formattedResult,
        error: null,
      );
      _saveToHistory(expression, formattedResult);
    } else {
      state = state.copyWith(
        error: result.error,
      );
    }
  }

  /// Update live result preview
  void _updateLiveResult() {
    if (state.expression.isEmpty) {
      state = state.copyWith(liveResult: null);
      return;
    }

    final result = _engine.getLiveResult(state.expression);
    if (result.isSuccess && result.hasValue) {
      final formattedResult = Formatter.formatNumber(
        result.value!,
        decimalPlaces: AppConstants.defaultDecimalPlaces,
      );
      state = state.copyWith(liveResult: formattedResult);
    } else {
      state = state.copyWith(liveResult: null);
    }
  }

  /// Save calculation to history
  Future<void> _saveToHistory(String expression, String result) async {
    // TODO: Implement history saving
    // final historyItem = CalculationHistory(
    //   expression: expression,
    //   result: result,
    //   timestamp: DateTime.now(),
    // );
    // await StorageService.instance.addHistory(historyItem);
  }
}

/// Calculator provider
final calculatorProvider = StateNotifierProvider<CalculatorNotifier, CalculatorState>((ref) {
  return CalculatorNotifier();
});
