import 'package:flutter/material.dart';

class GradientBackground extends StatelessWidget {
  final Animation<Alignment> animation;
  final Widget child;
  final Color primaryColor;
  final Color secondaryColor;

  const GradientBackground({
    super.key,
    required this.animation,
    required this.child,
    required this.primaryColor,
    required this.secondaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: animation.value,
              end: animation.value == Alignment.bottomLeft
                  ? Alignment.topRight
                  : Alignment.bottomLeft,
              colors: [primaryColor, secondaryColor],
              stops: const [0.2, 0.8],
            ),
          ),
          child: child,
        );
      },
    );
  }
}