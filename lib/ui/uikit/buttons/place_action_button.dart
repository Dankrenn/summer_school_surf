import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PlaceActionButton extends StatelessWidget {
  final String iconPath;
  final String label;
  final VoidCallback onTap;
  final Color colorIcon;

  const PlaceActionButton({
    super.key,
    required this.iconPath,
    required this.label,
    required this.onTap,
    required this.colorIcon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            SvgPicture.asset(iconPath, color: colorIcon),
            const SizedBox(width: 4),
            Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.normal),
            ),
          ],
        ),
      ),
    );
  }
}
