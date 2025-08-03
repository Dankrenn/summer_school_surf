import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../uikit/place_card/card_info_error.dart';
import '../../../../../../uikit/place_card/place_card_search.dart';
import '../../place_list_vm.dart';

class SearchResultsView extends StatelessWidget {
  const SearchResultsView({super.key});

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<PlaceListViewModel>(context);
    final theme = Theme.of(context);

    if (model.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (model.error != null) return Center(child: Text(model.error!));

    return model.searchResults.isEmpty
        ? Center(
            child: CardInfoError(
              iconPath: 'assets/place_pages/search_icon.svg',
              title: "Ничего не найдено",
              subtitle: 'Попробуйте изменить параметры поиска',
              iconColor: theme.colorScheme.secondary.withOpacity(0.6),
              titleColor: theme.colorScheme.secondary.withOpacity(0.6),
              subTitleColor: theme.colorScheme.secondary.withOpacity(0.6),
            ),
          )
        : ListView.builder(
            itemCount: model.searchResults.length,
            itemBuilder: (context, index) => PlaceCardSearch(
              place: model.searchResults[index],
              onTap: () =>
                  model.goScreenDetail(context, model.searchResults[index]),
            ),
          );
  }
}
