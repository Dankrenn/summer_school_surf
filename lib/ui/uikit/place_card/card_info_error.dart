import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CardInfoError extends StatelessWidget {
  final String iconPath;
  final String title;
  String subtitle;
  final Color iconColor;
  final Color titleColor;
  Color subTitleColor;

  CardInfoError({
    super.key,
    required this.iconPath,
    required this.title,
    this.subtitle = "",
    required this.iconColor,
    required this.titleColor,
    this.subTitleColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(iconPath, color: iconColor, height: 200),
          const SizedBox(height: 32),
          Text(
            title,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: titleColor,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            subtitle,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(height: 1.5, color: subTitleColor),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
