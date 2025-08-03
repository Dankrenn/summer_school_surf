import 'package:flutter/material.dart';
import 'package:summer_school_surf/global_settings/theme/theme_app.dart';
import '../../service/hive_storage_service.dart';
import '../../service/storage_service.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = false;
  final StorageService _storage;

  ThemeProvider({StorageService? storage})
      : _storage = storage ?? HiveStorageService();

  bool get isDarkMode => _isDarkMode;

  Future<void> init() async {
    _isDarkMode = await _storage.isDarkMode();
    notifyListeners();
  }

  Future<void> updateTheme() async {
    _isDarkMode = !_isDarkMode;
    await _storage.setDarkMode(_isDarkMode);
    notifyListeners();
  }

  ThemeData get theme => _isDarkMode ? ThemeApp.darkTheme : ThemeApp.lightTheme;
}