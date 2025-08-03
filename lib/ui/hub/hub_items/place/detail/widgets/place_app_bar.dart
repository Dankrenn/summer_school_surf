import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../detail_place_vm.dart';


class PlaceAppBar extends StatelessWidget {
  const PlaceAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<DetailPlaceViewModel>(context);
    final hasMultipleImages = model.images.length > 1;

    return SliverAppBar(
      expandedHeight: 300,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          children: [
            const _ImageGallery(),
            if (hasMultipleImages) const _PageIndicator(),
          ],
        ),
      ),
      pinned: true,
    );
  }
}

class _ImageGallery extends StatelessWidget {
  const _ImageGallery();

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<DetailPlaceViewModel>(context);

    return PageView.builder(
      controller: model.pageController,
      itemCount: model.images.length,
      onPageChanged: model.onPageChanged,
      itemBuilder: (context, index) => _ImageItem(imageUrl: model.images[index]),
    );
  }
}

class _ImageItem extends StatelessWidget {
  final String imageUrl;

  const _ImageItem({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<DetailPlaceViewModel>(context);

    return GestureDetector(
      onTap: model.toggleFullScreen,
      child: Image.network(
        imageUrl,
        fit: BoxFit.cover,
        width: double.infinity,
      ),
    );
  }
}

class _PageIndicator extends StatelessWidget {
  const _PageIndicator();

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<DetailPlaceViewModel>(context);

    return Positioned(
      bottom: 16,
      left: 0,
      right: 0,
      child:Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          model.images.length,
              (index) => _IndicatorDot(isActive: model.currentPage == index),
        ),
      )
    );
  }
}

class _IndicatorDot extends StatelessWidget {
  final bool isActive;

  const _IndicatorDot({required this.isActive});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isActive ? theme.colorScheme.onError : theme.colorScheme.secondary.withOpacity(0.6),
        ),
      ),
    );
  }
}