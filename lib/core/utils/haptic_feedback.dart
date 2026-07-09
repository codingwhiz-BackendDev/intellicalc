import 'package:vibration/vibration.dart';
import 'package:flutter/foundation.dart';

/// Utility class for haptic feedback
class HapticFeedback {
  static bool _isEnabled = true;

  static void setEnabled(bool enabled) {
    _isEnabled = enabled;
  }

  /// Light haptic feedback for button presses
  static Future<void> light() async {
    if (!_isEnabled || kIsWeb) return;
    try {
      await Vibration.hasVibrator().then((hasVibrator) async {
        if (hasVibrator == true) {
          await Vibration.vibrate(duration: 10, amplitude: 50);
        }
      });
    } catch (e) {
      // Ignore errors
    }
  }

  /// Medium haptic feedback for important actions
  static Future<void> medium() async {
    if (!_isEnabled || kIsWeb) return;
    try {
      await Vibration.hasVibrator().then((hasVibrator) async {
        if (hasVibrator == true) {
          await Vibration.vibrate(duration: 25, amplitude: 100);
        }
      });
    } catch (e) {
      // Ignore errors
    }
  }

  /// Heavy haptic feedback for errors or important events
  static Future<void> heavy() async {
    if (!_isEnabled || kIsWeb) return;
    try {
      await Vibration.hasVibrator().then((hasVibrator) async {
        if (hasVibrator == true) {
          await Vibration.vibrate(duration: 50, amplitude: 150);
        }
      });
    } catch (e) {
      // Ignore errors
    }
  }

  /// Success haptic feedback pattern
  static Future<void> success() async {
    if (!_isEnabled || kIsWeb) return;
    try {
      await Vibration.hasVibrator().then((hasVibrator) async {
        if (hasVibrator == true) {
          await Vibration.vibrate(duration: 10, amplitude: 100);
          await Future.delayed(const Duration(milliseconds: 50));
          await Vibration.vibrate(duration: 10, amplitude: 100);
        }
      });
    } catch (e) {
      // Ignore errors
    }
  }

  /// Error haptic feedback pattern
  static Future<void> error() async {
    if (!_isEnabled || kIsWeb) return;
    try {
      await Vibration.hasVibrator().then((hasVibrator) async {
        if (hasVibrator == true) {
          await Vibration.vibrate(duration: 30, amplitude: 150);
          await Future.delayed(const Duration(milliseconds: 30));
          await Vibration.vibrate(duration: 30, amplitude: 150);
        }
      });
    } catch (e) {
      // Ignore errors
    }
  }

  /// Warning haptic feedback pattern
  static Future<void> warning() async {
    if (!_isEnabled || kIsWeb) return;
    try {
      await Vibration.hasVibrator().then((hasVibrator) async {
        if (hasVibrator == true) {
          await Vibration.vibrate(duration: 20, amplitude: 120);
        }
      });
    } catch (e) {
      // Ignore errors
    }
  }
}
