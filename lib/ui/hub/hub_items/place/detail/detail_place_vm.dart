import 'package:flutter/material.dart';

import '../../../../../domain/place/place.dart';
import '../../../../../service/storage_service.dart';

class DetailPlaceViewModel extends ChangeNotifier {
  final Place initialPlace;
  final VoidCallback onToggleFavorite;
  final StorageService storageService;
  final PageController pageController = PageController();

  late List<String> images;
  late Place _currentPlace;
  int _currentPage = 0;
  bool _isFullScreen = false;

  DetailPlaceViewModel({
    required this.initialPlace,
    required this.onToggleFavorite,
    required this.storageService,
  }) {
    _currentPlace = initialPlace;
    images = initialPlace.imageUrls ?? [];
  }


  int get currentPage => _currentPage;
  bool get isFullScreen => _isFullScreen;
  Place get place => _currentPlace;
  bool get isFavorite => _currentPlace.isFavorite;


  void onPageChanged(int index) {
    _currentPage = index;
    notifyListeners();
  }

  void nextPage() {
    if (_currentPage < images.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void previousPage() {
    if (_currentPage > 0) {
      pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> toggleFavorite() async {
    onToggleFavorite();
    _currentPlace = _currentPlace.copyWith(isFavorite: !_currentPlace.isFavorite);
    notifyListeners();
  }

  Future<void> sharePlace() async {
    // TODO: Implement share functionality
  }

  void toggleFullScreen() {
    _isFullScreen = !_isFullScreen;
    notifyListeners();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}