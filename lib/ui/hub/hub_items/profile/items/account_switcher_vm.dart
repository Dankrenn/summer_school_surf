import 'package:flutter/material.dart';
import 'package:summer_school_surf/domain/user/user.dart';
import 'package:summer_school_surf/global_settings/navigation/navigator_app.dart';
import 'package:summer_school_surf/service/storage_service.dart';

class AccountSwitcherViewModel extends ChangeNotifier {
  final StorageService storageService;
  User? _currentUser;

  AccountSwitcherViewModel({required this.storageService});

  List<User> get users => storageService.getAllUsers();
  User? get currentUser => _currentUser ?? storageService.getActiveUser();

  Future<void> switchAccount(BuildContext context, User user) async {
    await storageService.switchActiveUser(user.id);
    _currentUser = user;
    Navigator.of(context).pop();
    notifyListeners();
  }

  void navigateToRegistration(BuildContext context) {
    Navigator.of(context).pop(); // Закрываем текущий bottom sheet
    NavigatorApp.pushRegistration(context);
  }
}