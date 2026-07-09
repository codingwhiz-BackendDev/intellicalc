import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import '../core/constants/app_constants.dart';
import '../models/app_settings.dart';
import '../models/calculation_history.dart';
import '../models/memory_item.dart';

/// Storage service using Hive for local data persistence
class StorageService {
  static StorageService? _instance;
  static StorageService get instance => _instance ??= StorageService._();
  
  StorageService._();

  late Box<AppSettings> _settingsBox;
  late Box<CalculationHistory> _historyBox;
  late Box<MemoryItem> _memoryBox;
  late Box _currencyBox;

  bool _isInitialized = false;

  /// Initialize Hive and open boxes
  Future<void> initialize() async {
    if (_isInitialized) return;

    // Initialize Hive
    await Hive.initFlutter();
    
    // Register adapters
    Hive.registerAdapter(AppSettingsAdapter());
    Hive.registerAdapter(CalculationHistoryAdapter());
    Hive.registerAdapter(MemoryItemAdapter());

    // Open boxes
    _settingsBox = await Hive.openBox<AppSettings>(AppConstants.settingsKey);
    _historyBox = await Hive.openBox<CalculationHistory>(AppConstants.historyKey);
    _memoryBox = await Hive.openBox<MemoryItem>(AppConstants.memoryKey);
    _currencyBox = await Hive.openBox(AppConstants.currencyRatesKey);

    _isInitialized = true;
  }

  // Settings Operations
  AppSettings getSettings() {
    if (!_isInitialized) throw Exception('Storage not initialized');
    return _settingsBox.get('default') ?? AppSettings();
  }

  Future<void> saveSettings(AppSettings settings) async {
    if (!_isInitialized) throw Exception('Storage not initialized');
    await _settingsBox.put('default', settings);
  }

  // History Operations
  List<CalculationHistory> getHistory({int limit = AppConstants.defaultHistoryItems}) {
    if (!_isInitialized) throw Exception('Storage not initialized');
    
    final items = _historyBox.values.toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
    
    if (items.length > limit) {
      return items.sublist(0, limit);
    }
    return items;
  }

  Future<void> addHistory(CalculationHistory item) async {
    if (!_isInitialized) throw Exception('Storage not initialized');
    
    // Enforce max history limit
    if (_historyBox.length >= AppConstants.maxHistoryItems) {
      final oldest = _historyBox.values
          .reduce((a, b) => a.timestamp.isBefore(b.timestamp) ? a : b);
      await oldest.delete();
    }
    
    await _historyBox.put(item.id, item);
  }

  Future<void> deleteHistory(String id) async {
    if (!_isInitialized) throw Exception('Storage not initialized');
    await _historyBox.delete(id);
  }

  Future<void> clearHistory() async {
    if (!_isInitialized) throw Exception('Storage not initialized');
    await _historyBox.clear();
  }

  Future<void> togglePinHistory(String id) async {
    if (!_isInitialized) throw Exception('Storage not initialized');
    final item = _historyBox.get(id);
    if (item != null) {
      await item.copyWith(isPinned: !item.isPinned).save();
    }
  }

  List<CalculationHistory> searchHistory(String query) {
    if (!_isInitialized) throw Exception('Storage not initialized');
    
    final lowerQuery = query.toLowerCase();
    return _historyBox.values
        .where((item) =>
            item.expression.toLowerCase().contains(lowerQuery) ||
            item.result.toLowerCase().contains(lowerQuery))
        .toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  // Memory Operations
  List<MemoryItem> getMemory() {
    if (!_isInitialized) throw Exception('Storage not initialized');
    return _memoryBox.values.toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp));
  }

  Future<void> addMemory(MemoryItem item) async {
    if (!_isInitialized) throw Exception('Storage not initialized');
    await _memoryBox.put(item.id, item);
  }

  Future<void> clearMemory() async {
    if (!_isInitialized) throw Exception('Storage not initialized');
    await _memoryBox.clear();
  }

  double? getLatestMemoryValue() {
    if (!_isInitialized) throw Exception('Storage not initialized');
    final memory = getMemory();
    return memory.isNotEmpty ? memory.first.value : null;
  }

  // Currency Operations
  Future<void> saveCurrencyRates(Map<String, dynamic> rates) async {
    if (!_isInitialized) throw Exception('Storage not initialized');
    await _currencyBox.putAll(rates);
  }

  Map<String, dynamic> getCurrencyRates() {
    if (!_isInitialized) throw Exception('Storage not initialized');
    return _currencyBox.toMap().cast<String, dynamic>();
  }

  DateTime? getCurrencyLastUpdate() {
    if (!_isInitialized) throw Exception('Storage not initialized');
    final timestamp = _currencyBox.get('last_update') as int?;
    return timestamp != null ? DateTime.fromMillisecondsSinceEpoch(timestamp) : null;
  }

  Future<void> setCurrencyLastUpdate(DateTime timestamp) async {
    if (!_isInitialized) throw Exception('Storage not initialized');
    await _currencyBox.put('last_update', timestamp.millisecondsSinceEpoch);
  }

  /// Close all boxes
  Future<void> close() async {
    if (!_isInitialized) return;
    await _settingsBox.close();
    await _historyBox.close();
    await _memoryBox.close();
    await _currencyBox.close();
    _isInitialized = false;
  }
}
