import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:summer_school_surf/service/storage_service.dart';
import 'package:summer_school_surf/ui/tutorial/tutorial_vm.dart';
import 'package:summer_school_surf/ui/tutorial/widgets/bottom_controls.dart';
import 'package:summer_school_surf/ui/tutorial/widgets/skip_button.dart';

import 'items/tutorial_pages.dart';


class TutorialView extends StatelessWidget {
  const TutorialView({super.key});

  @override
  Widget build(BuildContext context) {
    final storageService = Provider.of<StorageService>(context, listen: false);

    return ChangeNotifierProvider(
      create: (_) => TutorialViewModel(storageService: storageService),
      child: const _TutorialViewContent(),
    );
  }
}

class _TutorialViewContent extends StatelessWidget {
  const _TutorialViewContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SafeArea(
          child: Column(
            children: const [
              SkipButton(),
              Expanded(child: TutorialPages()),
              BottomControls(),
            ],
          ),
        ),
      ),
    );
  }
}