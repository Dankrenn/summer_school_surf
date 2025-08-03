import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:summer_school_surf/ui/hub/hub_items/place/list/items/search/search_view.dart';
import 'package:summer_school_surf/ui/hub/hub_items/place/list/place_list_vm.dart';
import '../../../../../service/storage_service.dart';
import '../../../../uikit/inputs/text_field_search_place.dart';
import '../../../../uikit/place_card/place_card_list.dart';
import 'items/search/search_results_view.dart';

class PlaceListView extends StatelessWidget {
  const PlaceListView({super.key});

  @override
  Widget build(BuildContext context) {
    final storageService = Provider.of<StorageService>(context, listen: false);

    return ChangeNotifierProvider(
      create: (_) => PlaceListViewModel(storageService: storageService),
      child: const _PlaceListScaffold(),
    );
  }
}

class _PlaceListScaffold extends StatelessWidget {
  const _PlaceListScaffold();

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<PlaceListViewModel>(context);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Интересные места"),
        actions: [
          if (model.selectedFilterType != null)
            Chip(
              label: Text(
                model.selectedFilterType!.split('.').last,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onPrimary,
                ),
              ),
              backgroundColor: theme.colorScheme.primary,
              deleteIcon: const Icon(Icons.close, size: 16),
              onDeleted: () => model.applyFilter(null),
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFieldSearchPlace(
              hintText: 'Поиск',
              onCategoryPressed: () => model.handleFilterTap(context),
              onChanged: model.handleSearchChanged,
              onTap: model.handleSearchTap,
              iconPath: model.isSearchMode && model.currentSearchQuery == null
                  ? "assets/place_pages/close_in_search_str.svg"
                  : "assets/place_pages/go_category_icon.svg",
              colorIcon: model.isSearchMode && model.currentSearchQuery == null
                  ? theme.colorScheme.secondary
                  : theme.colorScheme.primary,
              focusNode: model.searchFocusNode,
              controller: model.searchController,
            ),
            const SizedBox(height: 28),
            if (model.isSearchMode)
              model.currentSearchQuery == null
                  ? const Expanded(child: SearchView())
                  : Expanded(child: SearchResultsView())
            else if (model.isLoading)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else if (model.error != null)
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(15.0),
                        child: SvgPicture.asset(
                          "assets/place_pages/error.svg",
                          color: theme.colorScheme.error,
                        ),
                      ),
                      Text(model.error!),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: model.loadPlaces,
                        child: const Text('Попробовать снова'),
                      ),
                    ],
                  ),
                ),
              )
            else
                Expanded(
                  child: ListView.builder(
                    itemCount: model.filteredPlaces.length,
                    itemBuilder: (context, index) {
                      final place = model.filteredPlaces[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: PlaceCard(
                          place: place,
                          showFavoriteButton: true,
                          onTap: () => model.goScreenDetail(context, place),
                          onLikeTap: () => model.toggleFavorite(place),
                          isFavorite: place.isFavorite,
                        ),
                      );
                    },
                  ),
                ),
          ],
        ),
      ),
    );
  }
}
