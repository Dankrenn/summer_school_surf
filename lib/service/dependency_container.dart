import 'package:summer_school_surf/service/storage_service.dart';
import 'package:summer_school_surf/service/hive_storage_service.dart';
import 'package:summer_school_surf/global_settings/theme/theme_provider.dart';

class DependencyContainer {
  final StorageService storageService;
  final ThemeProvider themeProvider;

  DependencyContainer({
    required this.storageService,
    required this.themeProvider,
  });

  factory DependencyContainer.init() {
    final storageService = HiveStorageService();
    final themeProvider = ThemeProvider();

    return DependencyContainer(
      storageService: storageService,
      themeProvider: themeProvider,
    );
  }
}