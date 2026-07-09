import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'core/utils/haptic_feedback.dart';

enum CalculatorButtonType {
  number,
  operator,
  equals,
  decimal,
  memory,
  scientific,
  function,
}

/// Animated calculator button
class CalculatorButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final CalculatorButtonType type;
  final double? width;
  final double? height;

  const CalculatorButton({
    super.key,
    required this.label,
    required this.onPressed,
    required this.type,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: width,
        height: height,
        child: Material(
          color: _getBackgroundColor(context),
          borderRadius: BorderRadius.circular(16),
          elevation: 0,
          child: InkWell(
            onTap: () {
              HapticFeedback.light();
              onPressed();
            },
            borderRadius: BorderRadius.circular(16),
            splashColor: _getSplashColor(context),
            child: Center(
              child: Text(
                label,
                style: _getTextStyle(context),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ).animate().scale(
        duration: 150.ms,
        curve: Curves.easeOut,
      ).then().scale(
        duration: 150.ms,
        curve: Curves.easeIn,
      ),
    );
  }

  Color _getBackgroundColor(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    switch (type) {
      case CalculatorButtonType.number:
        return isDark 
            ? theme.colorScheme.surface 
            : theme.colorScheme.surface;
      case CalculatorButtonType.operator:
        return theme.colorScheme.primaryContainer;
      case CalculatorButtonType.equals:
        return theme.colorScheme.primary;
      case CalculatorButtonType.decimal:
        return isDark 
            ? theme.colorScheme.surface 
            : theme.colorScheme.surface;
      case CalculatorButtonType.memory:
        return theme.colorScheme.secondaryContainer;
      case CalculatorButtonType.scientific:
        return theme.colorScheme.tertiaryContainer;
      case CalculatorButtonType.function:
        return theme.colorScheme.surfaceVariant;
    }
  }

  Color _getSplashColor(BuildContext context) {
    return Theme.of(context).colorScheme.onSurface.withOpacity(0.1);
  }

  TextStyle? _getTextStyle(BuildContext context) {
    final theme = Theme.of(context);
    final color = _getTextColor(context);

    return theme.textTheme.headlineSmall?.copyWith(
      color: color,
      fontWeight: _getFontWeight(),
    );
  }

  Color _getTextColor(BuildContext context) {
    final theme = Theme.of(context);

    switch (type) {
      case CalculatorButtonType.equals:
        return theme.colorScheme.onPrimary;
      default:
        return theme.colorScheme.onSurface;
    }
  }

  FontWeight _getFontWeight() {
    switch (type) {
      case CalculatorButtonType.equals:
      case CalculatorButtonType.operator:
        return FontWeight.bold;
      default:
        return FontWeight.normal;
    }
  }
}
