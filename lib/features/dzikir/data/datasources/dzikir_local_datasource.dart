import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/dzikir_model.dart';

abstract class DzikirLocalDataSource {
  Future<DzikirModel> getDzikir();
  Future<void> saveDzikir(DzikirModel dzikir);
  Future<void> resetDzikir();
}

class DzikirLocalDataSourceImpl implements DzikirLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const String _key = 'dzikir_data';

  DzikirLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<DzikirModel> getDzikir() async {
    final jsonString = sharedPreferences.getString(_key);
    if (jsonString != null) {
      return DzikirModel.fromJson(json.decode(jsonString));
    }
    return const DzikirModel(count: 0, target: 33, name: 'Subhanallah');
  }

  @override
  Future<void> saveDzikir(DzikirModel dzikir) async {
    await sharedPreferences.setString(_key, json.encode(dzikir.toJson()));
  }

  @override
  Future<void> resetDzikir() async {
    final dzikir = const DzikirModel(count: 0, target: 33, name: 'Subhanallah');
    await saveDzikir(dzikir);
  }
}
