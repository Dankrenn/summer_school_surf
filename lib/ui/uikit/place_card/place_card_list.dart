import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../domain/place/place.dart';

class PlaceCard extends StatelessWidget {
  final Place place;
  final bool showDeleteButton;
  final bool showShareButton;
  final bool showFavoriteButton;
  final VoidCallback onTap;
  final VoidCallback? onTapDelete;
  final VoidCallback? onTapShare;
  final VoidCallback? onLikeTap;
  final double imageHeight;
  final bool isFavorite;

  const PlaceCard({
    super.key,
    required this.place,
    required this.onTap,
    this.onTapDelete,
    this.onTapShare,
    this.onLikeTap,
    this.showDeleteButton = false,
    this.showShareButton = false,
    this.showFavoriteButton = false,
    this.imageHeight = 120,
    this.isFavorite = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                _ImagePlace(place: place, height: imageHeight),
                _TypePlace(place: place),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Row(
                    children: [
                      if (showFavoriteButton) ...[
                        _FavoriteIcon(
                          isFavorite: isFavorite,
                          onTap: onLikeTap!,
                        ),
                        const SizedBox(width: 8),
                      ],
                      if (showShareButton) ...[
                        _ActionIcon(
                          onTap: onTapShare!,
                          iconPath: 'assets/place_pages/share.svg',
                          color: theme.colorScheme.onError,
                        ),
                        const SizedBox(width: 8),
                      ],
                      if (showDeleteButton)
                        _ActionIcon(
                          onTap: onTapDelete!,
                          iconPath: 'assets/place_pages/close.svg',
                          color: theme.colorScheme.onError,
                        ),
                    ],
                  ),
                ),
              ],
            ),
            _ContentPlace(place: place),
          ],
        ),
      ),
    );
  }
}

class _ImagePlace extends StatelessWidget {
  final Place place;
  final double height;

  const _ImagePlace({required this.place, required this.height});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: place.imageUrls?.isNotEmpty == true
          ? Image.network(
              place.imageUrls!.first,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const _NoPhotoPlaceholder(),
            )
          : const _NoPhotoPlaceholder(),
    );
  }
}

class _NoPhotoPlaceholder extends StatelessWidget {
  const _NoPhotoPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Center(child: SvgPicture.asset("assets/place_pages/no_photos.svg"));
  }
}

class _TypePlace extends StatelessWidget {
  final Place place;

  const _TypePlace({required this.place});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Positioned(
      left: 16,
      top: 16,
      child: Text(
        place.type.name.toUpperCase(),
        style: theme.textTheme.labelSmall,
      ),
    );
  }
}

class _FavoriteIcon extends StatelessWidget {
  final bool isFavorite;
  final VoidCallback onTap;

  const _FavoriteIcon({required this.isFavorite, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: onTap,
      child: SvgPicture.asset(
        isFavorite
            ? "assets/menu/select_place_favorite.svg"
            : "assets/menu/unselect_place_favorite.svg",
        color: isFavorite ? theme.colorScheme.error : theme.colorScheme.onError,
      ),
    );
  }
}

class _ActionIcon extends StatelessWidget {
  final String iconPath;
  final Color color;
  final VoidCallback onTap;

  const _ActionIcon({
    required this.onTap,
    required this.iconPath,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: onTap,
      child: SvgPicture.asset(iconPath, color: color),
    );
  }
}

class _ContentPlace extends StatelessWidget {
  final Place place;

  const _ContentPlace({required this.place});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            place.name,
            style: theme.textTheme.titleMedium,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            place.description ?? '',
            style: theme.textTheme.bodySmall,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
