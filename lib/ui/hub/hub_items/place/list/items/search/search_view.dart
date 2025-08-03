import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../uikit/place_card/card_search_history.dart';
import '../../place_list_vm.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final model = Provider.of<PlaceListViewModel>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Text('Вы искали', style: theme.textTheme.titleMedium),
        ),

        Expanded(
          child: model.searchHistory.isEmpty
              ? Center(
                  child: Text(
                    'История поиска пуста',
                    style: theme.textTheme.bodyLarge,
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.only(top: 8.0),
                  itemCount: model.searchHistory.length,
                  separatorBuilder: (context, index) =>
                      const Divider(height: 1),
                  itemBuilder: (context, index) {
                    return CardSearchHistory(
                      searchText: model.searchHistory[index],
                      onRemove: () =>
                          model.removeSearchItem(model.searchHistory[index]),
                      onSearch: () => model.search(model.searchHistory[index]),
                    );
                  },
                ),
        ),

        if (model.searchHistory.isNotEmpty)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Center(
              child: TextButton(
                onPressed: model.clearSearchHistory,
                child: Text('Очистить историю'),
              ),
            ),
          ),
        Center(
          child: TextButton(
            onPressed: model.toggleSearchMode,
            child: const Text('Назад к списку'),
          ),
        ),
      ],
    );
  }
}
