import 'package:flutter/foundation.dart';
import 'package:hive_ce/hive_ce.dart';

class HiveService {
  factory HiveService() {
    return _instance;
  }
  HiveService._();

  static const _local = 'local';

  static HiveService get _instance => HiveService._();

  late final Box<String> _box;

  Future<void> init() async {
    _box = await Hive.openBox<String>(_local);
    if (kDebugMode) {
      print('HiveService().init()');
    }
  }

  Future<void> add(String key, String value) async {
    await _box.put(key, value);
  }

  Future<void> remove(String key) async {
    await _box.delete(key);
  }

  String? get(String key) {
    return _box.get(key);
  }

  Future<void> clear() async {
    await _box.clear();
  }
}
