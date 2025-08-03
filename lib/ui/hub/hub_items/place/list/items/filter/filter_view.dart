import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:summer_school_surf/domain/place/place_type.dart';
import 'package:summer_school_surf/global_settings/navigation/navigator_app.dart';

class FilterView extends StatefulWidget {
  const FilterView({super.key});

  @override
  State<FilterView> createState() => _FilterViewState();
}

class _FilterViewState extends State<FilterView> {
  PlaceType? _selectedType;

  final Map<PlaceType, String> _typeIcons = {
    PlaceType.cafe: 'assets/category_place/cafe.svg',
    PlaceType.hotel: 'assets/category_place/hotel.svg',
    PlaceType.museum: 'assets/category_place/museum.svg',
    PlaceType.park: 'assets/category_place/park.svg',
    PlaceType.restaurant: 'assets/category_place/restaurant.svg',
    PlaceType.other: 'assets/category_place/special_place.svg',
    PlaceType.monument: 'assets/category_place/special_place.svg',
    PlaceType.theatre: 'assets/category_place/museum.svg',
    PlaceType.temple: 'assets/category_place/museum.svg',
    PlaceType.shopping: 'assets/category_place/special_place.svg',
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final types = PlaceType.values;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => NavigatorApp.popWithFilter(context, null),
        ),
        title: const Text('Фильтр по типу'),
        actions: [
          IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              setState(() => _selectedType = null);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1,
              ),
              itemCount: types.length,
              itemBuilder: (context, index) {
                final type = types[index];
                return _TypeItem(
                  iconPath: _typeIcons[type]!,
                  type: type,
                  isSelected: _selectedType == type,
                  onTap: () {
                    setState(() {
                      _selectedType = _selectedType == type ? null : type;
                    });
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _selectedType != null
                      ? theme.colorScheme.primary
                      : theme.colorScheme.secondary,
                  foregroundColor: _selectedType != null
                      ? theme.colorScheme.onPrimary
                      : theme.colorScheme.onSurfaceVariant,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: _selectedType != null
                    ? () => NavigatorApp.popWithFilter(
                  context,
                  _selectedType.toString(),
                )
                    : null,
                child: Text(
                  'Показать',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TypeItem extends StatelessWidget {
  final String iconPath;
  final PlaceType type;
  final bool isSelected;
  final VoidCallback onTap;

  const _TypeItem({
    required this.iconPath,
    required this.type,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SvgPicture.asset(
                iconPath,
                width: 48,
                height: 48,
              ),
              if (isSelected)
                const Positioned(
                  bottom: 0,
                  child: Icon(Icons.check_circle, color: Colors.green, size: 24),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            type.toString().split('.').last,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}