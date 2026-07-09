import 'package:hive/hive.dart';

part 'memory_item.g.dart';

@HiveType(typeId: 2)
class MemoryItem extends HiveObject {
  @HiveField(0)
  final String id;
  
  @HiveField(1)
  final double value;
  
  @HiveField(2)
  final DateTime timestamp;

  MemoryItem({
    required this.id,
    required this.value,
    required this.timestamp,
  });

  MemoryItem copyWith({
    String? id,
    double? value,
    DateTime? timestamp,
  }) {
    return MemoryItem(
      id: id ?? this.id,
      value: value ?? this.value,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'value': value,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory MemoryItem.fromJson(Map<String, dynamic> json) {
    return MemoryItem(
      id: json['id'] as String,
      value: (json['value'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }
}
