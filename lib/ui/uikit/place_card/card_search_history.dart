import 'package:flutter/material.dart';

class CardSearchHistory extends StatelessWidget {
  final String searchText;
  final VoidCallback onRemove;
  final VoidCallback onSearch;

  const CardSearchHistory({
    super.key,
    required this.searchText,
    required this.onRemove,
    required this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16.0),
      title: Text(
        searchText,
        style: theme.textTheme.bodyLarge?.copyWith(
          color: theme.colorScheme.onSurface,
        ),
      ),
      trailing: IconButton(
        icon: Icon(
          Icons.close,
          size: 20,
          color: theme.colorScheme.onSurface.withOpacity(0.6),
        ),
        onPressed: onRemove,
      ),
      onTap: onSearch,
    );
  }
}