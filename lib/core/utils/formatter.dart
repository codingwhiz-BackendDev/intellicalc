import 'package:intl/intl.dart';
import '../constants/app_constants.dart';

/// Utility class for formatting numbers and expressions
class Formatter {
  /// Format a number with specified decimal places and thousands separator
  static String formatNumber(
    double value, {
    int decimalPlaces = AppConstants.defaultDecimalPlaces,
    bool useThousandsSeparator = true,
  }) {
    if (value.isNaN || value.isInfinite) {
      return value.toString();
    }

    // Handle very large or very small numbers with scientific notation
    if (value.abs() >= 1e15 || (value.abs() < 1e-10 && value != 0)) {
      return value.toStringAsExponential(decimalPlaces);
    }

    String pattern = '#,##0';
    if (decimalPlaces > 0) {
      pattern += '.${'0' * decimalPlaces}';
    }

    final formatter = NumberFormat(
      useThousandsSeparator ? pattern : pattern.replaceAll(',', ''),
      'en_US',
    );

    return formatter.format(value);
  }

  /// Format a number without thousands separator (for display)
  static String formatDisplayNumber(double value, {int decimalPlaces = AppConstants.defaultDecimalPlaces}) {
    return formatNumber(value, decimalPlaces: decimalPlaces, useThousandsSeparator: false);
  }

  /// Parse a string to a double, handling various formats
  static double? parseNumber(String input) {
    try {
      // Remove thousands separators
      final cleaned = input.replaceAll(',', '');
      return double.parse(cleaned);
    } catch (e) {
      return null;
    }
  }

  /// Format expression for display (replace operators with symbols)
  static String formatExpression(String expression) {
    return expression
        .replaceAll('*', '×')
        .replaceAll('/', '÷')
        .replaceAll('sqrt', '√')
        .replaceAll('pi', 'π')
        .replaceAll('e', 'e');
  }

  /// Convert degrees to radians
  static double degreesToRadians(double degrees) {
    return degrees * (3.141592653589793 / 180);
  }

  /// Convert radians to degrees
  static double radiansToDegrees(double radians) {
    return radians * (180 / 3.141592653589793);
  }

  /// Truncate number to fit display
  static String truncateForDisplay(String value, {int maxLength = AppConstants.maxDisplayDigits}) {
    if (value.length <= maxLength) return value;
    
    // Try to truncate while preserving decimal places
    final parts = value.split('.');
    if (parts.length == 2) {
      final integerPart = parts[0];
      final decimalPart = parts[1];
      final availableLength = maxLength - integerPart.length - 1; // -1 for decimal point
      
      if (availableLength > 0) {
        return '$integerPart.${decimalPart.substring(0, availableLength)}';
      }
    }
    
    // If still too long, use scientific notation
    final number = double.tryParse(value);
    if (number != null) {
      return number.toStringAsExponential(4);
    }
    
    return value.substring(0, maxLength);
  }

  /// Format timestamp for history display
  static String formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inDays < 1) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return DateFormat('MMM dd, yyyy').format(timestamp);
    }
  }

  /// Export history to CSV format
  static String exportHistoryToCsv(List<Map<String, dynamic>> history) {
    final buffer = StringBuffer();
    buffer.writeln('Expression,Result,Timestamp,Note');
    
    for (final item in history) {
      final expression = (item['expression'] as String).replaceAll(',', ';');
      final result = (item['result'] as String).replaceAll(',', ';');
      final timestamp = item['timestamp'] as String;
      final note = (item['note'] as String? ?? '').replaceAll(',', ';');
      
      buffer.writeln('$expression,$result,$timestamp,$note');
    }
    
    return buffer.toString();
  }
}
