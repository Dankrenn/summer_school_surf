import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:summer_school_surf/ui/hub/hub_items/place/detail/detail_place_vm.dart';
import 'package:summer_school_surf/ui/hub/hub_items/place/detail/widgets/place_app_bar.dart';
import 'package:summer_school_surf/ui/hub/hub_items/place/detail/widgets/place_content.dart';
import '../../../../../domain/place/place.dart';
import '../../../../../service/storage_service.dart';


class DetailPlaceView extends StatelessWidget {
  final Place place;
  final VoidCallback onToggleFavorite;

  const DetailPlaceView({
    super.key,
    required this.place,
    required this.onToggleFavorite,
  });


  @override
  Widget build(BuildContext context) {
    final storageService = Provider.of<StorageService>(context, listen: false);

    return ChangeNotifierProvider(
      create: (context) => DetailPlaceViewModel(
        initialPlace: place,
        onToggleFavorite: onToggleFavorite,
        storageService: storageService,
      ),
      child: const _DetailPlaceScaffold(),
    );

  }
}

class _DetailPlaceScaffold extends StatelessWidget {
  const _DetailPlaceScaffold();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const PlaceAppBar(),
          const SliverToBoxAdapter(child: PlaceContent()),
        ],
      ),
    );
  }
}