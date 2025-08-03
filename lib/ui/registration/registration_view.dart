import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:summer_school_surf/service/storage_service.dart';
import 'package:summer_school_surf/ui/registration/registration_vm.dart';
import 'package:summer_school_surf/ui/uikit/buttons/button_save.dart';
import 'package:summer_school_surf/ui/uikit/inputs/text_field_input.dart';

class RegistrationView extends StatelessWidget {
  const RegistrationView({super.key});

  @override
  Widget build(BuildContext context) {
    final storageService = Provider.of<StorageService>(context, listen: false);

    return ChangeNotifierProvider(
      create: (_) => RegistrationViewModel(storageService: storageService),
      child: const _RegistrationScaffold(),
    );
  }
}

class _RegistrationScaffold extends StatelessWidget {
  const _RegistrationScaffold();

  @override
  Widget build(BuildContext context) {
    final model = context.watch<RegistrationViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Регистрация'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFieldInput(
                controller: model.nameController,
                labelText: 'Ваше имя',
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Пожалуйста, введите имя';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ButtonSave(
                text: 'Сохранить',
                onPressed: () => model.registerUser(context),
                width: double.infinity,
              ),
            ],
          ),
        ),
      ),
    );
  }
}