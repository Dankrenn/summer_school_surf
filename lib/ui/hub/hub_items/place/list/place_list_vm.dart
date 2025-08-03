import 'dart:async';
import 'package:flutter/material.dart';
import 'package:summer_school_surf/domain/place/place.dart';
import 'package:summer_school_surf/domain/user/user.dart';
import 'package:summer_school_surf/service/storage_service.dart';
import '../../../../../global_settings/navigation/navigator_app.dart';
import '../../../../../service/place_api.dart';

class PlaceListViewModel extends ChangeNotifier {
  final StorageService storageService;
  final PlaceApi placeApi;


  final TextEditingController searchController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();


  List<Place> _places = [];
  List<Place> get places => _places;
  int get placesCount => _places.length;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  bool _isSearchMode = false;
  bool get isSearchMode => _isSearchMode;

  List<String> _searchHistory = [];
  List<String> get searchHistory => _searchHistory;

  String? _currentSearchQuery;
  String? get currentSearchQuery => _currentSearchQuery;

  List<Place> _searchResults = [];
  List<Place> get searchResults => _searchResults;

  String? _selectedFilterType;
  String? get selectedFilterType => _selectedFilterType;

  Timer? _searchDebounceTimer;

  PlaceListViewModel({
    required this.storageService,
    PlaceApi? placeApi,
  }) : placeApi = placeApi ?? PlaceApi() {
    _init();
  }

  Future<void> _init() async {
    await loadPlaces();
    _loadSearchHistory();
  }

  void _loadSearchHistory() {
    _searchHistory = currentUser.searchHistory;
  }

  User get currentUser => storageService.getActiveUser()!;


  void handleSearchTap() {
    if (!_isSearchMode) {
      toggleSearchMode();
      searchFocusNode.requestFocus();
    }
  }

  void handleFilterTap(BuildContext context) async {
    final type = await NavigatorApp.pushFilter(context);
    applyFilter(type);
  }

  void handleSearchPressed() {
    if (_isSearchMode && _currentSearchQuery == null) {
      toggleSearchMode();
    } else {
      search('');
      toggleSearchMode();
    }
  }

  void handleSearchChanged(String value) {
    if (_isSearchMode) {
      search(value);
    }
  }

  List<Place> get filteredPlaces {
    if (_selectedFilterType == null) return _places;

    final typeName = _selectedFilterType!.split('.').last;
    return _places.where((place) => place.type.name == typeName).toList();
  }

  void toggleSearchMode([String? value]) {
    if (value != null && value.isNotEmpty) {
      _currentSearchQuery = value;
      if (!currentUser.searchHistory.contains(value)) {
        currentUser.searchHistory.add(value);
        storageService.saveUser(currentUser);
        _searchHistory = currentUser.searchHistory;
      }
    }
    _isSearchMode = !_isSearchMode;
    notifyListeners();
  }

  void search(String query) async {
    _searchDebounceTimer?.cancel();

    if (query.isEmpty) {
      _searchResults = [];
      _currentSearchQuery = null;
      notifyListeners();
      return;
    }

    _searchDebounceTimer = Timer(const Duration(milliseconds: 300), () async {
      if (query.length < 4) return;

      _isLoading = true;
      notifyListeners();

      try {
        _searchResults = await placeApi.searchPlaces(query);
        _currentSearchQuery = query;

        if (!currentUser.searchHistory.contains(query)) {
          currentUser.searchHistory.add(query);
          storageService.saveUser(currentUser);
          _searchHistory = currentUser.searchHistory;
        }
      } catch (e) {
        _error = 'Ошибка поиска: $e';
      } finally {
        _isLoading = false;
        notifyListeners();
      }
    });
  }

  void applyFilter(String? type) {
    _selectedFilterType = type;
    notifyListeners();
    loadPlaces();
  }

  void clearSearchHistory() {
    currentUser.searchHistory.clear();
    storageService.saveUser(currentUser);
    _searchHistory = currentUser.searchHistory;
    notifyListeners();
  }

  void removeSearchItem(String item) {
    currentUser.searchHistory.removeAt(currentUser.searchHistory.indexOf(item));
    storageService.saveUser(currentUser);
    _searchHistory = currentUser.searchHistory;
    notifyListeners();
  }

  Future<void> loadPlaces() async {
    _isLoading = true;
    _error = null;
    try {
      final List<Place> apiPlaces;

      if (_selectedFilterType != null) {
        apiPlaces = await placeApi.getPlacesByType(_selectedFilterType!);
      } else {
        apiPlaces = await placeApi.getAllPlaces();
      }

      final favoritePlaces = currentUser.favoritePlaces ?? [];
      _places = apiPlaces.map((apiPlace) {
        final isFavorite = favoritePlaces.any((favPlace) => favPlace.id == apiPlace.id);
        return apiPlace.copyWith(isFavorite: isFavorite);
      }).toList();

    } catch (e) {
      _error = 'Не удалось загрузить места. Попробуйте позже.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void toggleFavorite(Place place) {
    final index = _places.indexWhere((p) => p.id == place.id);
    if (index == -1) return;

    final newFavoriteStatus = !place.isFavorite;
    _places[index] = place.copyWith(isFavorite: newFavoriteStatus);

    if (newFavoriteStatus) {
      currentUser.favoritePlaces.add(place);
    } else {
      currentUser.favoritePlaces.removeWhere((p) => p.id == place.id);
    }

    storageService.saveUser(currentUser);
    notifyListeners();
  }

  void goScreenDetail(BuildContext context, Place place) {
    NavigatorApp.pushPlaceDetail(
      context,
      place,
          () => toggleFavorite(place),
    );
  }

  @override
  void dispose() {
    _searchDebounceTimer?.cancel();
    searchController.dispose();
    searchFocusNode.dispose();
    placeApi.close();
    super.dispose();
  }
}