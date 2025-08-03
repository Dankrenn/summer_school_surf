import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:summer_school_surf/ui/uikit/place_card/card_info_error.dart';
import '../tutorial_vm.dart';

class TutorialPages extends StatelessWidget {
  const TutorialPages({super.key});

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<TutorialViewModel>(context);
    final pages = _buildPages(context);

    return PageView(
      controller: model.pageController,
      children: pages,
      onPageChanged: model.updateCurrentPage,
    );
  }

  List<Widget> _buildPages(BuildContext context) {
    final theme = Theme.of(context);
    return [
      CardInfoError(
        title: 'Добро пожаловать в Путеводитель',
        subtitle: 'Ищи новые локации и сохраняй самые любимые',
        iconPath: 'assets/tutorial/indicator.svg',
        iconColor: theme.colorScheme.onSecondary,
        titleColor: theme.colorScheme.onSurface,
        subTitleColor: theme.colorScheme.secondary.withOpacity(0.6),
      ),
      CardInfoError(
        title: 'Добро пожаловать в Путеводитель',
        iconPath: 'assets/tutorial/backpack.svg',
        subtitle: 'Достигай цели максимально быстро и комфортно',
        iconColor: theme.colorScheme.onSecondary,
        titleColor: theme.colorScheme.onSurface,
        subTitleColor: theme.colorScheme.secondary.withOpacity(0.6),
      ),
      CardInfoError(
        title: 'Добавляй места, которые нашёл сам',
        subtitle: 'Делись самыми интересными и помоги нам стать лучше!',
        iconPath: 'assets/tutorial/finger.svg',
        iconColor: theme.colorScheme.onSecondary,
        titleColor: theme.colorScheme.onSurface,
        subTitleColor: theme.colorScheme.secondary.withOpacity(0.6),
      ),
    ];
  }
}
