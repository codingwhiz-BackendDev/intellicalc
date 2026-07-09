import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../providers/calculator_provider.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/haptic_feedback.dart';
import '../../../../widgets/calculator_button.dart';

/// Main calculator screen
class CalculatorScreen extends ConsumerStatefulWidget {
  const CalculatorScreen({super.key});

  @override
  ConsumerState<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends ConsumerState<CalculatorScreen> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(calculatorProvider);
    final calculatorNotifier = ref.read(calculatorProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: OrientationBuilder(
          builder: (context, orientation) {
            if (orientation == Orientation.landscape) {
              return _buildLandscapeLayout(state, calculatorNotifier);
            }
            return _buildPortraitLayout(state, calculatorNotifier);
          },
        ),
      ),
    );
  }

  Widget _buildPortraitLayout(CalculatorState state, CalculatorNotifier notifier) {
    return Column(
      children: [
        _buildTopBar(state, notifier),
        _buildDisplay(state),
        if (state.error != null) _buildErrorBanner(state),
        Expanded(
          child: _buildKeypad(state, notifier),
        ),
      ],
    );
  }

  Widget _buildLandscapeLayout(CalculatorState state, CalculatorNotifier notifier) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Column(
            children: [
              _buildTopBar(state, notifier),
              _buildDisplay(state),
              if (state.error != null) _buildErrorBanner(state),
              Expanded(
                child: _buildKeypad(state, notifier),
              ),
            ],
          ),
        ),
        Expanded(
          flex: 1,
          child: _buildScientificPanel(state, notifier),
        ),
      ],
    );
  }

  Widget _buildTopBar(CalculatorState state, CalculatorNotifier notifier) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              HapticFeedback.light();
              // Navigate to history
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              HapticFeedback.light();
              // Navigate to settings
            },
          ),
          IconButton(
            icon: Icon(state.isScientificMode ? Icons.calculate : Icons.science),
            onPressed: () {
              HapticFeedback.light();
              notifier.toggleScientificMode();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDisplay(CalculatorState state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Expression display
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Text(
              state.expression.isNotEmpty ? state.expression : '0',
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                  ),
              textAlign: TextAlign.end,
            ),
          ),
          const SizedBox(height: 8),
          // Result display
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Text(
              state.liveResult ?? state.error ?? '0',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    color: state.error != null 
                        ? Theme.of(context).colorScheme.error
                        : Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.end,
            ).animate().fadeIn(duration: 300.ms),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorBanner(CalculatorState state) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.errorContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.error_outline,
                color: Theme.of(context).colorScheme.error,
                size: 20,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  state.error!,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          if (state.suggestion != null) ...[
            const SizedBox(height: 4),
            Text(
              state.suggestion!,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onErrorContainer,
                fontSize: 12,
              ),
            ),
          ],
        ],
      ),
    ).animate().shake(duration: 500.ms).fadeIn(),
  }

  Widget _buildKeypad(CalculatorState state, CalculatorNotifier notifier) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Memory row
          if (!state.isScientificMode) _buildMemoryRow(state, notifier),
          // Number pad
          Expanded(
            child: _buildNumberPad(state, notifier),
          ),
        ],
      ),
    );
  }

  Widget _buildMemoryRow(CalculatorState state, CalculatorNotifier notifier) {
    return Row(
      children: [
        _buildMemoryButton('MC', () => notifier.memoryClear()),
        _buildMemoryButton('MR', () => notifier.memoryRecall()),
        _buildMemoryButton('M+', () => notifier.memoryAdd()),
        _buildMemoryButton('M-', () => notifier.memorySubtract()),
        _buildMemoryButton('MS', () => notifier.memoryStore()),
      ],
    );
  }

  Widget _buildMemoryButton(String label, VoidCallback onPressed) {
    return Expanded(
      child: CalculatorButton(
        label: label,
        onPressed: onPressed,
        type: CalculatorButtonType.memory,
      ),
    );
  }

  Widget _buildNumberPad(CalculatorState state, CalculatorNotifier notifier) {
    return Column(
      children: [
        _buildButtonRow(['7', '8', '9', '÷'], state, notifier),
        _buildButtonRow(['4', '5', '6', '×'], state, notifier),
        _buildButtonRow(['1', '2', '3', '-'], state, notifier),
        _buildButtonRow(['0', '.', '=', '+'], state, notifier),
      ],
    );
  }

  Widget _buildButtonRow(
    List<String> labels,
    CalculatorState state,
    CalculatorNotifier notifier,
  ) {
    return Expanded(
      child: Row(
        children: labels.map((label) {
          return Expanded(
            child: CalculatorButton(
              label: label,
              onPressed: () => _handleButtonPress(label, state, notifier),
              type: _getButtonType(label),
            ),
          );
        }).toList(),
      ),
    );
  }

  CalculatorButtonType _getButtonType(String label) {
    if (['÷', '×', '-', '+'].contains(label)) {
      return CalculatorButtonType.operator;
    } else if (label == '=') {
      return CalculatorButtonType.equals;
    } else if (label == '.') {
      return CalculatorButtonType.decimal;
    } else {
      return CalculatorButtonType.number;
    }
  }

  void _handleButtonPress(
    String label,
    CalculatorState state,
    CalculatorNotifier notifier,
  ) {
    HapticFeedback.light();

    switch (label) {
      case '=':
        notifier.evaluate();
        break;
      case 'C':
        notifier.clear();
        break;
      case 'AC':
        notifier.clearAll();
        break;
      case '⌫':
        notifier.deleteCharacter();
        break;
      default:
        notifier.appendCharacter(label);
    }
  }

  Widget _buildScientificPanel(CalculatorState state, CalculatorNotifier notifier) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Text(
            'Scientific',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          Expanded(
            child: GridView.count(
              crossAxisCount: 3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              children: [
                _buildSciButton('sin', () => notifier.appendCharacter('sin(')),
                _buildSciButton('cos', () => notifier.appendCharacter('cos(')),
                _buildSciButton('tan', () => notifier.appendCharacter('tan(')),
                _buildSciButton('√', () => notifier.appendCharacter('√(')),
                _buildSciButton('x²', () => notifier.appendCharacter('^2')),
                _buildSciButton('x³', () => notifier.appendCharacter('^3')),
                _buildSciButton('π', () => notifier.appendCharacter('π')),
                _buildSciButton('e', () => notifier.appendCharacter('e')),
                _buildSciButton('(', () => notifier.appendCharacter('(')),
                _buildSciButton(')', () => notifier.appendCharacter(')')),
                _buildSciButton('log', () => notifier.appendCharacter('log(')),
                _buildSciButton('ln', () => notifier.appendCharacter('ln(')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSciButton(String label, VoidCallback onPressed) {
    return CalculatorButton(
      label: label,
      onPressed: onPressed,
      type: CalculatorButtonType.scientific,
    );
  }
}
