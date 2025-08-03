import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class TextFieldSearchPlace extends StatelessWidget {
  final String hintText;
  final VoidCallback onCategoryPressed;
  final ValueChanged<String>? onChanged;
  final String iconPath;
  final Color colorIcon;
  final VoidCallback? onTap;
  final FocusNode? focusNode;
  final TextEditingController? controller;

  const TextFieldSearchPlace({
    super.key,
    required this.hintText,
    required this.onCategoryPressed,
    this.onChanged,
    required this.iconPath,
    required this.colorIcon,
    this.onTap,
    this.focusNode,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TextField(
      controller: controller,
      focusNode: focusNode,
      onChanged: onChanged,
      onTap: onTap,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: theme.textTheme.bodySmall,
        filled: true,
        fillColor: theme.colorScheme.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 0),
        prefixIcon: Padding(
          padding: const EdgeInsets.all(12),
          child: SvgPicture.asset(
            "assets/place_pages/search_icon.svg",
            color: theme.colorScheme.secondary,
          ),
        ),
        suffixIcon: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: IconButton(
            icon: SvgPicture.asset(
              iconPath,
              width: 24,
              height: 24,
              color: colorIcon,
            ),
            onPressed: onCategoryPressed,
          ),
        ),
      ),
    );
  }
}