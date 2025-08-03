import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:summer_school_surf/ui/hub/hub_items/place/favorite/place_favorites_vm.dart';
import 'package:summer_school_surf/ui/uikit/place_card/card_info_error.dart';
import '../../../../../service/storage_service.dart';
import '../../../../uikit/place_card/place_card_list.dart';

class PlaceFavoritesView extends StatelessWidget {
  const PlaceFavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    final storageService = Provider.of<StorageService>(context, listen: false);
    return ChangeNotifierProvider(
      create: (_) => PlaceFavoritesViewModel(storageService: storageService),
      child: Scaffold(
        appBar: AppBar(title: const Text("Избранное")),
        body: const _FavoritePlacesList(),
      ),
    );
  }
}

class _FavoritePlacesList extends StatelessWidget {
  const _FavoritePlacesList();

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<PlaceFavoritesViewModel>(context);
    final theme = Theme.of(context);

    if (model.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (model.favoritePlaces.isEmpty) {
      return Center(
        child: CardInfoError(
          iconPath: "assets/place_favorite/no_place.svg",
          title: "Пусто",
          iconColor: theme.colorScheme.secondary.withOpacity(0.6),
          titleColor: theme.colorScheme.secondary.withOpacity(0.6),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: model.favoritePlaces.length,
      itemBuilder: (context, index) {
        var place = model.favoritePlaces[index];
        place = place.copyWith(isFavorite: true);
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: PlaceCard(
            place: place,
            showShareButton: true,
            showDeleteButton: true,
            onTap: () => model.goScreenDetail(context, place),
            onTapDelete: () => model.removeFromFavorites(place),
            onTapShare: () => model.sharePlace(context, place),
          ),
        );
      },
    );
  }
}
