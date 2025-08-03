import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../uikit/buttons/place_action_button.dart';
import '../detail_place_vm.dart';

class PlaceContent extends StatelessWidget {
  const PlaceContent({super.key});

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<DetailPlaceViewModel>(context);
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Text(
            model.place.name,
            style: theme.textTheme.displaySmall?.copyWith(),
          ),
          const SizedBox(height: 8),
          Text(
            model.place.type.name,
            style: theme.textTheme.bodySmall?.copyWith(),
          ),
          const SizedBox(height: 16),
          Text(
            model.place.description ?? '',
            style: theme.textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.normal,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 24),
          Divider(
            height: 1,
            thickness: 1,
            color: theme.dividerColor.withOpacity(0.1),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              PlaceActionButton(
                iconPath: 'assets/place_pages/share.svg',
                label: 'Поделиться',
                onTap: model.sharePlace,
                colorIcon: theme.colorScheme.onError,
              ),
              PlaceActionButton(
                iconPath: model.place.isFavorite
                    ? 'assets/menu/select_place_favorite.svg'
                    : "assets/menu/unselect_place_favorite.svg",
                label: model.place.isFavorite ? 'В избранном' : "В избранное",
                onTap: model.toggleFavorite,
                colorIcon: model.place.isFavorite
                    ? theme.colorScheme.error
                    : theme.colorScheme.onError,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
