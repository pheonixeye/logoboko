import 'package:flutter/foundation.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:logoboko/exceptions/hive_store_exception.dart';

class HiveService {
  factory HiveService() {
    return _instance;
  }
  HiveService._();

  static const _local = 'local';

  static HiveService get _instance => HiveService._();

  static late final Box<String> _box;

  Future<void> init() async {
    _box = await Hive.openBox<String>(_local);
    if (kDebugMode) {
      print('HiveService().init()');
    }
  }

  Future<void> add(String key, String value) async {
    try {
      await _box.put(key, value);
    } catch (e) {
      throw HiveStoreException(e.toString());
    }
  }

  Future<void> remove(String key) async {
    if (_box.containsKey(key)) {
      try {
        await _box.delete(key);
      } catch (e) {
        throw HiveStoreException(e.toString());
      }
    }
  }

  String? get(String key) {
    try {
      return _box.get(key);
    } catch (e) {
      throw HiveStoreException(e.toString());
    }
  }

  Future<void> clear() async {
    try {
      await _box.clear();
    } catch (e) {
      throw HiveStoreException(e.toString());
    }
  }
}
