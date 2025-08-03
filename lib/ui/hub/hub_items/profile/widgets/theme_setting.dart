import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../profile_vm.dart';


class ThemeSetting extends StatelessWidget {
  const ThemeSetting({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final model = context.watch<ProfileViewModel>();

    return SizedBox(
      height: 56,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  Icons.dark_mode,
                  size: 20,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 16),
              Text(
                "Тёмная тема",
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurface,
                  fontWeight: FontWeight.normal
                ),
              ),
            ],
          ),
          Switch.adaptive(
            value: model.getIsDark(context),
            onChanged: (value) => model.updateTheme(context),
            activeColor: theme.colorScheme.primary,
          ),
        ],
      ),
    );
  }
}