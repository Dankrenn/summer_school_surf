import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:summer_school_surf/service/storage_service.dart';
import 'package:summer_school_surf/ui/hub/hub_items/profile/profile_vm.dart';
import 'package:summer_school_surf/ui/hub/hub_items/profile/widgets/settings_card.dart';
import 'package:summer_school_surf/ui/hub/hub_items/profile/widgets/switch_account.dart';
import 'package:summer_school_surf/ui/hub/hub_items/profile/widgets/theme_setting.dart';
import 'package:summer_school_surf/ui/hub/hub_items/profile/widgets/tutorial_setting.dart';
import 'package:summer_school_surf/ui/hub/hub_items/profile/widgets/user_header.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final storageService = Provider.of<StorageService>(context, listen: false);

    return ChangeNotifierProvider(
      create: (_) => ProfileViewModel(storageService: storageService),
      child: const _ProfileViewContent(),
    );
  }
}

class _ProfileViewContent extends StatelessWidget {
  const _ProfileViewContent();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final model = context.watch<ProfileViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text("Профиль")),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),
              if (model.currentUser != null)
                UserHeader(name: model.currentUser!.name),
              const SizedBox(height: 40),

              // Настройки
              Text('Настройки', style: theme.textTheme.bodySmall),
              const SizedBox(height: 12),
              const SettingsCard(
                children: [
                  ThemeSetting(),
                  TutorialSetting(),
                ],
              ),
              const SizedBox(height: 24),

              // Аккаунт
              Text('Аккаунт', style: theme.textTheme.bodySmall),
              const SizedBox(height: 12),
              const SettingsCard(
                children: [SwitchAccount()],
              ),
            ],
          ),
        ),
      ),
    );
  }
}