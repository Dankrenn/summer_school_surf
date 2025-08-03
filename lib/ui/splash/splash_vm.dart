import 'package:flutter/material.dart';
import '../../global_settings/navigation/navigator_app.dart';
import '../../service/storage_service.dart';
import 'package:provider/provider.dart';

class SplashViewModel with ChangeNotifier {
  final AnimationController controller;
  late final Animation<Alignment> gradientAnimation;
  final StorageService storageService;

  SplashViewModel({
    required TickerProvider vsync,
    required this.storageService,
  }) : controller = AnimationController(
    vsync: vsync,
    duration: const Duration(seconds: 2),
  ) {
    _setupAnimations();
  }

  void _setupAnimations() {
    gradientAnimation = Tween<Alignment>(
      begin: Alignment.bottomLeft,
      end: Alignment.topRight,
    ).animate(
      CurvedAnimation(parent: controller, curve: Curves.linear),
    );

    controller.repeat(reverse: true);
  }

  Future<void> handleNavigation(BuildContext context) async {
    await Future.delayed(const Duration(milliseconds: 2500));

    if (!context.mounted) return;

    final hasUsers = storageService.hasUsers();
    final hasActiveUser = storageService.hasActiveUser();
    final activeUser = storageService.getActiveUser();

    if (!hasUsers || !hasActiveUser || activeUser == null) {
      if (context.mounted) NavigatorApp.goRegistration(context);
    } else {
      if (context.mounted) {
        activeUser.hasCompletedTutorial
            ? NavigatorApp.goHub(context)
            : NavigatorApp.goTutorial(context);
      }
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}