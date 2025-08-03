import 'package:flutter/material.dart';
import 'package:summer_school_surf/global_settings/navigation/navigator_app.dart';
import 'package:summer_school_surf/service/storage_service.dart';

class RegistrationViewModel extends ChangeNotifier {
  final StorageService storageService;
  final TextEditingController nameController = TextEditingController();

  RegistrationViewModel({required this.storageService});

  String get name => nameController.text.trim();

  Future<void> registerUser(BuildContext context) async {
    if (name.isEmpty) return;

    try {
      await storageService.registerUser(name);

      if (context.mounted) {
        NavigatorApp.goTutorial(context);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Ошибка регистрации: ${e.toString()}')),
        );
      }
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }
}