import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:summer_school_surf/domain/user/user.dart';
import 'package:summer_school_surf/global_settings/navigation/navigator_app.dart';
import 'package:summer_school_surf/global_settings/theme/theme_provider.dart';
import 'package:summer_school_surf/service/storage_service.dart';

import 'items/account_switcher_view.dart';

class ProfileViewModel extends ChangeNotifier {
  final StorageService storageService;
  User? _currentUser;

  ProfileViewModel({required this.storageService});

  User? get currentUser => _currentUser ?? storageService.getActiveUser();

  bool getIsDark(BuildContext context) {
    return Provider.of<ThemeProvider>(context, listen: false).isDarkMode;
  }

  Future<void> updateTheme(BuildContext context) async {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    await themeProvider.updateTheme();
    notifyListeners();
  }

  void navigateToTutorial(BuildContext context) {
    NavigatorApp.pushTutorial(context);
  }

  Future<void> switchAccount(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const AccountSwitcherView(),
    );

    _currentUser = storageService.getActiveUser();
    notifyListeners();
  }
}