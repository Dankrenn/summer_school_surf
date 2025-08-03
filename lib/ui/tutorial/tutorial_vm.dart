import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:summer_school_surf/global_settings/navigation/routes_names.dart';
import 'package:summer_school_surf/service/storage_service.dart';
import '../../global_settings/navigation/navigator_app.dart';

class TutorialViewModel extends ChangeNotifier {
  final PageController pageController = PageController();
  final StorageService storageService;

  int _currentPage = 0;
  static const totalPages = 3;

  TutorialViewModel({required this.storageService});

  int get currentPage => _currentPage;
  bool get isLastPage => _currentPage == totalPages - 1;

  void updateCurrentPage(int page) {
    _currentPage = page;
    notifyListeners();
  }

  void skipTutorial(BuildContext context) {
    context.go(RoutesNames.hub);
  }

  Future<void> completeTutorial(BuildContext context) async {
    final user = storageService.getActiveUser();
    if (user == null || !context.mounted) return;

    user.hasCompletedTutorial = true;
    await storageService.saveUser(user);

    if (context.mounted) {
      NavigatorApp.goHub(context);
    }
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}