import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

import 'hub_vm.dart';

class HubView extends StatelessWidget {
  const HubView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HubViewModel(),
      child: const _HubViewContent(),
    );
  }
}

class _HubViewContent extends StatelessWidget {
  const _HubViewContent();

  @override
  Widget build(BuildContext context) {
    final model = context.watch<HubViewModel>();
    final theme = Theme.of(context);

    return Scaffold(
      body: model.currentTab,
      bottomNavigationBar: _buildBottomNavBar(context, model, theme),
    );
  }

  BottomNavigationBar _buildBottomNavBar(
      BuildContext context,
      HubViewModel model,
      ThemeData theme,
      ) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: model.currentTabIndex,
      onTap: model.changeTab,
      selectedItemColor: theme.colorScheme.primary,
      unselectedItemColor: theme.colorScheme.onSurface.withOpacity(0.6),
      items: [
        _buildNavItem(
          context,
          iconPath: 'assets/menu/unselect_place_list.svg',
          activeIconPath: 'assets/menu/select_place_list.svg',
          label: 'Места',
        ),
        _buildNavItem(
          context,
          iconPath: 'assets/menu/unselect_map.svg',
          activeIconPath: 'assets/menu/select_map.svg',
          label: 'Карта',
        ),
        _buildNavItem(
          context,
          iconPath: 'assets/menu/unselect_place_favorite.svg',
          activeIconPath: 'assets/menu/select_place_favorite.svg',
          label: 'Избранное',
        ),
        _buildNavItem(
          context,
          iconPath: 'assets/menu/unselect_settings.svg',
          activeIconPath: 'assets/menu/select_settings.svg',
          label: 'Профиль',
        ),
      ],
    );
  }

  BottomNavigationBarItem _buildNavItem(
      BuildContext context, {
        required String iconPath,
        required String activeIconPath,
        required String label,
      }) {
    final theme = Theme.of(context);

    return BottomNavigationBarItem(
      icon: SvgPicture.asset(
        iconPath,
        width: 24,
        height: 24,
        color: theme.colorScheme.onSurface.withOpacity(0.6),
      ),
      activeIcon: SvgPicture.asset(
        activeIconPath,
        width: 24,
        height: 24,
        color: theme.colorScheme.primary,
      ),
      label: label,
    );
  }
}