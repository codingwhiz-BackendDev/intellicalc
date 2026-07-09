import 'dart:math';
import 'package:math_expressions/math_expressions.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/formatter.dart';

/// Calculator engine for parsing and evaluating mathematical expressions
class CalculatorEngine {
  final AngleMode angleMode;

  CalculatorEngine({this.angleMode = AngleMode.degrees});

  /// Evaluate a mathematical expression and return the result
  EvaluationResult evaluate(String expression) {
    if (expression.trim().isEmpty) {
      return EvaluationResult.success(0.0);
    }

    try {
      // Pre-process the expression
      final processedExpression = _preprocessExpression(expression);
      
      // Parse the expression
      final parser = Parser();
      final exp = parser.parse(processedExpression);
      
      // Create context with custom functions
      final contextModel = _createContextModel();
      final result = exp.evaluate(EvaluationType.REAL, contextModel);
      
      return EvaluationResult.success(result);
    } catch (e) {
      // Try to detect and suggest corrections
      final suggestion = _detectAndSuggestCorrection(expression);
      return EvaluationResult.error(
        e.toString(),
        suggestion: suggestion,
      );
    }
  }

  /// Get live result preview for incomplete expression
  EvaluationResult getLiveResult(String expression) {
    if (expression.trim().isEmpty) {
      return EvaluationResult.success(null);
    }

    try {
      // Try to evaluate as-is
      final result = evaluate(expression);
      if (result.isSuccess) {
        return result;
      }

      // If evaluation fails, try to complete the expression
      final completed = _tryCompleteExpression(expression);
      if (completed != null) {
        return evaluate(completed);
      }

      return EvaluationResult.success(null);
    } catch (e) {
      return EvaluationResult.success(null);
    }
  }

  /// Solve linear equation (e.g., "2x+4=10" -> x=3)
  EvaluationResult solveEquation(String equation) {
    try {
      // Parse equation: ax + b = c
      final parts = equation.split('=');
      if (parts.length != 2) {
        return EvaluationResult.error('Invalid equation format');
      }

      final leftSide = parts[0].trim();
      final rightSide = parts[1].trim();

      // Simple linear equation solver: ax + b = c
      // Extract coefficients
      final a = _extractCoefficient(leftSide, 'x');
      final b = _extractConstant(leftSide);
      final c = double.parse(rightSide);

      if (a == 0) {
        return EvaluationResult.error('Cannot solve: coefficient of x is 0');
      }

      final x = (c - b) / a;
      return EvaluationResult.success(x, message: 'x = $x');
    } catch (e) {
      return EvaluationResult.error('Could not solve equation: ${e.toString()}');
    }
  }

  /// Calculate percentage (e.g., "20% of 450" -> 90)
  EvaluationResult calculatePercentage(String expression) {
    try {
      // Parse: "X% of Y"
      final regex = RegExp(r'(\d+(?:\.\d+)?)%\s*of\s*(\d+(?:\.\d+)?)');
      final match = regex.firstMatch(expression);

      if (match != null) {
        final percentage = double.parse(match.group(1)!);
        final value = double.parse(match.group(2)!);
        final result = (percentage / 100) * value;
        return EvaluationResult.success(result);
      }

      // Try simple percentage: "20%"
      if (expression.contains('%')) {
        final value = double.parse(expression.replaceAll('%', ''));
        return EvaluationResult.success(value / 100);
      }

      return EvaluationResult.error('Invalid percentage format');
    } catch (e) {
      return EvaluationResult.error('Could not calculate percentage');
    }
  }

  /// Pre-process expression for math_expressions library
  String _preprocessExpression(String expression) {
    var processed = expression;

    // Replace display symbols with math symbols
    processed = processed.replaceAll('×', '*');
    processed = processed.replaceAll('÷', '/');
    processed = processed.replaceAll('π', 'pi');
    processed = processed.replaceAll('√', 'sqrt');
    processed = processed.replaceAll('^', '^');

    // Handle percentage
    processed = processed.replaceAll('%', '/100');

    // Handle factorial
    processed = processed.replaceAll(RegExp(r'(\d+)!'), r'fact(\1)');

    return processed;
  }

  /// Create context model with custom mathematical functions
  ContextModel _createContextModel() {
    final context = ContextModel();

    // Define custom functions
    context.defineFunction('fact', (args) {
      if (args.isEmpty) return 1.0;
      final n = args[0].toInt();
      if (n < 0) throw Exception('Factorial of negative number');
      return _factorial(n).toDouble();
    });

    context.defineFunction('sin', (args) {
      if (args.isEmpty) return 0.0;
      final value = args[0];
      final radians = angleMode == AngleMode.degrees 
          ? Formatter.degreesToRadians(value) 
          : value;
      return sin(radians);
    });

    context.defineFunction('cos', (args) {
      if (args.isEmpty) return 1.0;
      final value = args[0];
      final radians = angleMode == AngleMode.degrees 
          ? Formatter.degreesToRadians(value) 
          : value;
      return cos(radians);
    });

    context.defineFunction('tan', (args) {
      if (args.isEmpty) return 0.0;
      final value = args[0];
      final radians = angleMode == AngleMode.degrees 
          ? Formatter.degreesToRadians(value) 
          : value;
      return tan(radians);
    });

    context.defineFunction('asin', (args) {
      if (args.isEmpty) return 0.0;
      final value = args[0];
      final result = asin(value);
      return angleMode == AngleMode.degrees 
          ? Formatter.radiansToDegrees(result) 
          : result;
    });

    context.defineFunction('acos', (args) {
      if (args.isEmpty) return 0.0;
      final value = args[0];
      final result = acos(value);
      return angleMode == AngleMode.degrees 
          ? Formatter.radiansToDegrees(result) 
          : result;
    });

    context.defineFunction('atan', (args) {
      if (args.isEmpty) return 0.0;
      final value = args[0];
      final result = atan(value);
      return angleMode == AngleMode.degrees 
          ? Formatter.radiansToDegrees(result) 
          : result;
    });

    context.defineFunction('log', (args) {
      if (args.isEmpty) return 0.0;
      return log(args[0]) / log(10); // Base 10 logarithm
    });

    context.defineFunction('ln', (args) {
      if (args.isEmpty) return 0.0;
      return log(args[0]); // Natural logarithm
    });

    context.defineFunction('abs', (args) {
      if (args.isEmpty) return 0.0;
      return args[0].abs();
    });

    context.defineFunction('floor', (args) {
      if (args.isEmpty) return 0.0;
      return args[0].floorToDouble();
    });

    context.defineFunction('ceil', (args) {
      if (args.isEmpty) return 0.0;
      return args[0].ceilToDouble();
    });

    context.defineFunction('sqrt', (args) {
      if (args.isEmpty) return 0.0;
      return sqrt(args[0]);
    });

    context.defineFunction('cbrt', (args) {
      if (args.isEmpty) return 0.0;
      return pow(args[0], 1/3);
    });

    return context;
  }

  /// Calculate factorial
  int _factorial(int n) {
    if (n <= 1) return 1;
    return n * _factorial(n - 1);
  }

  /// Try to complete an incomplete expression
  String? _tryCompleteExpression(String expression) {
    // Check for unbalanced parentheses
    final openParens = expression.split('(').length - 1;
    final closeParens = expression.split(')').length - 1;
    
    if (openParens > closeParens) {
      final missing = openParens - closeParens;
      return expression + ')' * missing;
    }

    // Check for trailing operator
    if (RegExp(r'[+\-*/^]$').hasMatch(expression)) {
      return expression.substring(0, expression.length - 1);
    }

    return null;
  }

  /// Detect errors and suggest corrections
  String? _detectAndSuggestCorrection(String expression) {
    // Check for double operators
    if (RegExp(r'[+\-*/]{2,}').hasMatch(expression)) {
      return 'Multiple operators detected. Please check your expression.';
    }

    // Check for unbalanced parentheses
    final openParens = expression.split('(').length - 1;
    final closeParens = expression.split(')').length - 1;
    if (openParens != closeParens) {
      if (openParens > closeParens) {
        final missing = openParens - closeParens;
        return 'Missing ${missing} closing parenthesis${missing > 1 ? 'es' : ''}';
      } else {
        final missing = closeParens - openParens;
        return 'Missing ${missing} opening parenthesis${missing > 1 ? 'es' : ''}';
      }
    }

    // Check for invalid characters
    if (RegExp(r'[^\d+\-*/().^%\s√πsincostanlnlogfactabsfloorsqrte]').hasMatch(expression)) {
      return 'Invalid characters detected in expression.';
    }

    return null;
  }

  /// Extract coefficient from linear expression
  double _extractCoefficient(String expression, String variable) {
    final regex = RegExp(r'([+-]?\d*\.?\d*)\*?' + RegExp.escape(variable));
    final match = regex.firstMatch(expression);
    
    if (match != null) {
      final coeffStr = match.group(1)!;
      if (coeffStr.isEmpty || coeffStr == '+') return 1.0;
      if (coeffStr == '-') return -1.0;
      return double.parse(coeffStr);
    }
    
    // Check if variable exists without coefficient
    if (expression.contains(variable)) {
      return 1.0;
    }
    
    return 0.0;
  }

  /// Extract constant from expression
  double _extractConstant(String expression) {
    final withoutVariable = expression.replaceAll(RegExp(r'[+-]?\d*\.?\d*\*?[xX]'), '');
    final cleaned = withoutVariable.replaceAll(RegExp(r'[^\d+\-./]'), '');
    
    if (cleaned.isEmpty) return 0.0;
    
    try {
      return double.parse(cleaned);
    } catch (e) {
      return 0.0;
    }
  }
}

/// Result of expression evaluation
class EvaluationResult {
  final double? value;
  final String? error;
  final String? suggestion;
  final String? message;

  EvaluationResult.success(this.value, {this.message})
      : error = null,
        suggestion = null;

  EvaluationResult.error(this.error, {this.suggestion, this.message})
      : value = null,
        message = null;

  bool get isSuccess => error == null;
  bool get hasError => error != null;
  bool get hasValue => value != null;
}
