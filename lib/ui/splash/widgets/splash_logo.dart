import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashLogo extends StatelessWidget {
  final Color color;
  final double size;

  const SplashLogo({
    super.key,
    required this.color,
    this.size = 150,
  });

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/icons_svg/logo.svg',
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}