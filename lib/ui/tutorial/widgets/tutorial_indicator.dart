import 'package:flutter/material.dart';

class TutorialIndicator extends StatelessWidget {
  final int currentIndex;
  final int itemCount;

  const TutorialIndicator({
    super.key,
    required this.currentIndex,
    required this.itemCount,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: 56,
      height: 8,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(itemCount, (index) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: index == currentIndex ? 24 : 8,
            height: 8,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: index == currentIndex
                  ? theme.colorScheme.primary
                  : theme.colorScheme.secondary.withOpacity(0.56),
            ),
          );
        }),
      ),
    );
  }
}