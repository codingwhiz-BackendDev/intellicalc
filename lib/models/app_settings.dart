import 'package:hive/hive.dart';
import '../core/constants/app_constants.dart';

part 'app_settings.g.dart';

@HiveType(typeId: 1)
class AppSettings extends HiveObject {
  @HiveField(0)
  AppTheme theme;
  
  @HiveField(1)
  bool darkMode;
  
  @HiveField(2)
  bool amoledMode;
  
  @HiveField(3)
  int decimalPrecision;
  
  @HiveField(4)
  bool thousandsSeparator;
  
  @HiveField(5)
  AngleMode angleMode;
  
  @HiveField(6)
  bool hapticFeedback;
  
  @HiveField(7)
  bool animationsEnabled;
  
  @HiveField(8)
  double fontSize;
  
  @HiveField(9)
  bool largeTextMode;
  
  @HiveField(10)
  bool highContrastMode;
  
  @HiveField(11)
  String language;

  AppSettings({
    this.theme = AppTheme.minimal,
    this.darkMode = true,
    this.amoledMode = false,
    this.decimalPrecision = AppConstants.defaultDecimalPlaces,
    this.thousandsSeparator = true,
    this.angleMode = AngleMode.degrees,
    this.hapticFeedback = true,
    this.animationsEnabled = true,
    this.fontSize = 1.0,
    this.largeTextMode = false,
    this.highContrastMode = false,
    this.language = 'en',
  });

  AppSettings copyWith({
    AppTheme? theme,
    bool? darkMode,
    bool? amoledMode,
    int? decimalPrecision,
    bool? thousandsSeparator,
    AngleMode? angleMode,
    bool? hapticFeedback,
    bool? animationsEnabled,
    double? fontSize,
    bool? largeTextMode,
    bool? highContrastMode,
    String? language,
  }) {
    return AppSettings(
      theme: theme ?? this.theme,
      darkMode: darkMode ?? this.darkMode,
      amoledMode: amoledMode ?? this.amoledMode,
      decimalPrecision: decimalPrecision ?? this.decimalPrecision,
      thousandsSeparator: thousandsSeparator ?? this.thousandsSeparator,
      angleMode: angleMode ?? this.angleMode,
      hapticFeedback: hapticFeedback ?? this.hapticFeedback,
      animationsEnabled: animationsEnabled ?? this.animationsEnabled,
      fontSize: fontSize ?? this.fontSize,
      largeTextMode: largeTextMode ?? this.largeTextMode,
      highContrastMode: highContrastMode ?? this.highContrastMode,
      language: language ?? this.language,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'theme': theme.name,
      'darkMode': darkMode,
      'amoledMode': amoledMode,
      'decimalPrecision': decimalPrecision,
      'thousandsSeparator': thousandsSeparator,
      'angleMode': angleMode.name,
      'hapticFeedback': hapticFeedback,
      'animationsEnabled': animationsEnabled,
      'fontSize': fontSize,
      'largeTextMode': largeTextMode,
      'highContrastMode': highContrastMode,
      'language': language,
    };
  }

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    return AppSettings(
      theme: AppTheme.values.firstWhere(
        (e) => e.name == json['theme'],
        orElse: () => AppTheme.minimal,
      ),
      darkMode: json['darkMode'] as bool? ?? true,
      amoledMode: json['amoledMode'] as bool? ?? false,
      decimalPrecision: json['decimalPrecision'] as int? ?? AppConstants.defaultDecimalPlaces,
      thousandsSeparator: json['thousandsSeparator'] as bool? ?? true,
      angleMode: AngleMode.values.firstWhere(
        (e) => e.name == json['angleMode'],
        orElse: () => AngleMode.degrees,
      ),
      hapticFeedback: json['hapticFeedback'] as bool? ?? true,
      animationsEnabled: json['animationsEnabled'] as bool? ?? true,
      fontSize: (json['fontSize'] as num?)?.toDouble() ?? 1.0,
      largeTextMode: json['largeTextMode'] as bool? ?? false,
      highContrastMode: json['highContrastMode'] as bool? ?? false,
      language: json['language'] as String? ?? 'en',
    );
  }
}
