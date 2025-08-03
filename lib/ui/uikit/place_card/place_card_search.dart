import 'package:flutter/material.dart';
import 'package:summer_school_surf/domain/place/place.dart';

class PlaceCardSearch extends StatelessWidget {
  final Place place;
  final VoidCallback onTap;

  const PlaceCardSearch({super.key, required this.place, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _CardContent(place: place, onTap: onTap),
        Divider(height: 1, indent: 16, endIndent: 16),
      ],
    );
  }
}

class _CardContent extends StatelessWidget {
  final Place place;
  final VoidCallback onTap;

  const _CardContent({required this.place, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        leading: _PlaceImage(place: place),
        title: Text(
          place.name,
          style: theme.textTheme.bodyLarge,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          place.type.toString().split('.').last,
          style: theme.textTheme.bodySmall,
        ),
        onTap: onTap,
      ),
    );
  }
}

class _PlaceImage extends StatelessWidget {
  final Place place;

  const _PlaceImage({required this.place});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasImages = place.imageUrls?.isNotEmpty == true;

    return SizedBox(
      width: 56,
      height: 56,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: hasImages
            ? Image.network(place.imageUrls!.first, fit: BoxFit.cover)
            : Icon(
                Icons.place,
                size: 56 * 0.6,
                color: theme.colorScheme.secondary.withOpacity(0.4),
              ),
      ),
    );
  }
}




