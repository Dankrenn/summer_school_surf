import 'package:flutter/material.dart';
import 'package:summer_school_surf/ui/hub/hub_items/place/favorite/place_favorites_view.dart';
import 'hub_items/place/list/place_list_view.dart';
import 'hub_items/place_map/place_map_view.dart';
import 'hub_items/profile/profile_view.dart';


class HubViewModel extends ChangeNotifier {
  int _currentTabIndex = 0;
  final List<Widget> _tabs = const [
    PlaceListView(),
    PlaceMapView(),
    PlaceFavoritesView(),
    ProfileView(),
  ];

  int get currentTabIndex => _currentTabIndex;
  List<Widget> get tabs => _tabs;
  Widget get currentTab => _tabs[_currentTabIndex];

  void changeTab(int newIndex) {
    if (newIndex != _currentTabIndex) {
      _currentTabIndex = newIndex;
      notifyListeners();
    }
  }
}