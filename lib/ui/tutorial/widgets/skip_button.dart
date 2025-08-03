import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../tutorial_vm.dart';

class SkipButton extends StatelessWidget {
  const SkipButton({super.key});

  @override
  Widget build(BuildContext context) {
    final model = context.read<TutorialViewModel>();
    final theme = Theme.of(context);

    return Align(
      alignment: Alignment.topRight,
      child: TextButton(
        onPressed: () => model.skipTutorial(context),
        child: Text(
          'Пропустить',
          style: TextStyle(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}