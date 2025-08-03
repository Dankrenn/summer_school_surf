import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../global_settings/navigation/router_app.dart';
import '../../global_settings/theme/theme_provider.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: themeProvider.theme,
          routerConfig: RouterApp().router,
        );
      },
    );
  }
}
