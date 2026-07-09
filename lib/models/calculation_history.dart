import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'calculation_history.g.dart';

@HiveType(typeId: 0)
class CalculationHistory extends HiveObject {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final String expression;
  
  @HiveField(2)
  final String result;
  
  @HiveField(3)
  final DateTime timestamp;
  
  @HiveField(4)
  final bool isPinned;
  
  @HiveField(5)
  final String? note;

  CalculationHistory({
    required this.expression,
    required this.result,
    required this.timestamp,
    this.isPinned = false,
    this.note,
  }) : id = const Uuid().v4();

  CalculationHistory copyWith({
    String? expression,
    String? result,
    DateTime? timestamp,
    bool? isPinned,
    String? note,
  }) {
    return CalculationHistory(
      expression: expression ?? this.expression,
      result: result ?? this.result,
      timestamp: timestamp ?? this.timestamp,
      isPinned: isPinned ?? this.isPinned,
      note: note ?? this.note,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'expression': expression,
      'result': result,
      'timestamp': timestamp.toIso8601String(),
      'isPinned': isPinned,
      'note': note,
    };
  }

  factory CalculationHistory.fromJson(Map<String, dynamic> json) {
    return CalculationHistory(
      id: json['id'] as String,
      expression: json['expression'] as String,
      result: json['result'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      isPinned: json['isPinned'] as bool? ?? false,
      note: json['note'] as String?,
    );
  }
}
