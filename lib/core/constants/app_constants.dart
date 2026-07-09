/// Application-wide constants
class AppConstants {
  // App Info
  static const String appName = 'IntelliCalc';
  static const String appVersion = '1.0.0';
  
  // Storage Keys
  static const String hiveBoxName = 'intellicalc_box';
  static const String settingsKey = 'app_settings';
  static const String historyKey = 'calculation_history';
  static const String memoryKey = 'calculator_memory';
  static const String currencyRatesKey = 'currency_rates';
  
  // Animation Durations
  static const int fastAnimationDuration = 150;
  static const int mediumAnimationDuration = 300;
  static const int slowAnimationDuration = 500;
  
  // Display Limits
  static const int maxDisplayDigits = 15;
  static const int maxDecimalPlaces = 10;
  static const int defaultDecimalPlaces = 6;
  
  // History Limits
  static const int maxHistoryItems = 1000;
  static const int defaultHistoryItems = 50;
  
  // Currency API
  static const String currencyApiUrl = 'https://api.exchangerate-api.com/v4/latest/';
  static const Duration currencyCacheDuration = Duration(hours: 24);
  
  // Voice Recognition
  static const Duration voiceTimeout = Duration(seconds: 5);
}

/// Calculator operation types
enum OperationType {
  add,
  subtract,
  multiply,
  divide,
  modulo,
  power,
  squareRoot,
  square,
  cube,
  sine,
  cosine,
  tangent,
  arcsine,
  arccosine,
  arctangent,
  naturalLog,
  log10,
  factorial,
  absolute,
  floor,
  ceiling,
  percentage,
  pi,
  e,
  leftParenthesis,
  rightParenthesis,
}

/// Theme types
enum AppTheme {
  minimal,
  gradient,
  glass,
  neon,
  classic,
  amoled,
  blue,
  purple,
  green,
  orange,
}

/// Angle modes
enum AngleMode {
  degrees,
  radians,
}

/// Converter categories
enum ConverterCategory {
  length,
  weight,
  temperature,
  area,
  volume,
  time,
  speed,
  data,
  pressure,
  energy,
  power,
  frequency,
  fuel,
}
