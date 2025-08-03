import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:summer_school_surf/service/dependency_container.dart';
import 'package:summer_school_surf/service/storage_service.dart';
import 'package:summer_school_surf/ui/app/app.dart';

import 'global_settings/theme/theme_provider.dart';

Future<void> run() async {
  WidgetsFlutterBinding.ensureInitialized();
  final dependencies = DependencyContainer.init();
  await dependencies.storageService.init();
  await dependencies.themeProvider.init();

  runApp(
    MultiProvider(
      providers: [
        Provider<StorageService>.value(value: dependencies.storageService),
        ChangeNotifierProvider<ThemeProvider>.value(value: dependencies.themeProvider),
      ],
      child: const App(),
    ),
  );
}