import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../uikit/buttons/button_save.dart';
import '../tutorial_vm.dart';
import 'tutorial_indicator.dart';

class BottomControls extends StatelessWidget {
  const BottomControls({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.watch<TutorialViewModel>();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 40.0),
      child: Column(
        children: [
          TutorialIndicator(
            currentIndex: model.currentPage,
            itemCount: TutorialViewModel.totalPages,
          ),
          const SizedBox(height: 24),
          if (model.isLastPage)
            ButtonSave(
              width: double.infinity,
              text: 'На Старт',
              onPressed: () => model.completeTutorial(context),
            ),
          if (!model.isLastPage) const SizedBox(height: 50),
        ],
      ),
    );
  }
}