import 'package:flutter/material.dart';
import 'package:summer_school_surf/domain/place/place.dart';
import 'package:summer_school_surf/service/storage_service.dart';
import '../../../../../global_settings/navigation/navigator_app.dart';

class PlaceFavoritesViewModel extends ChangeNotifier {
  final StorageService storageService;
  List<Place> _favoritePlaces = [];
  bool _isLoading = false;
  String? _error;

  PlaceFavoritesViewModel({required this.storageService}) {
    loadFavorites();
  }

  List<Place> get favoritePlaces => _favoritePlaces;

  bool get isLoading => _isLoading;

  String? get error => _error;

  Future<void> loadFavorites() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final user = storageService.getActiveUser();
      if (user != null) {
        _favoritePlaces = List<Place>.from(user.favoritePlaces);
      }
    } catch (e) {
      _error = 'Не удалось загрузить избранные места';
      debugPrint('Error loading favorites: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> removeFromFavorites(Place place) async {
    try {
      final user = storageService.getActiveUser();
      if (user != null) {
        user.favoritePlaces.removeWhere((p) => p.id == place.id);
        await storageService.saveUser(user);
        _favoritePlaces.removeWhere((p) => p.id == place.id);
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error removing favorite: $e');
    }
  }


  void sharePlace(BuildContext context, Place place) {}

  void goScreenDetail(BuildContext context, Place place) {
    NavigatorApp.pushPlaceDetail(context, place, () => removeFromFavorites(place));
  }
}
