import 'dart:ui';

import 'package:provider/provider.dart';
import 'package:summer_school_surf/global_settings/navigation/routes_names.dart';
import 'package:go_router/go_router.dart';
import '../../domain/place/place.dart';

import '../../ui/hub/hub_items/place/detail/detail_place_view.dart';
import '../../ui/hub/hub_items/place/list/items/filter/filter_view.dart';
import '../../ui/hub/hub_items/place/list/place_list_vm.dart';
import '../../ui/hub/hub_view.dart';
import '../../ui/registration/registration_view.dart';
import '../../ui/splash/splash_view.dart';
import '../../ui/tutorial/tutorial_view.dart';

class RouterApp {
  static final GoRouter _router = GoRouter(
    initialLocation: RoutesNames.splash,
    routes: [
      GoRoute(
        path: RoutesNames.splash,
        builder: (context, state) => SplashView(),
      ),
      GoRoute(
        path: RoutesNames.tutorial,
        builder: (context, state) => TutorialView(),
      ),
      GoRoute(
        path: RoutesNames.registration,
        builder: (context, state) => RegistrationView(),
      ),
      GoRoute(
        path: RoutesNames.hub,
        builder: (context, state) => const HubView(),
      ),
      GoRoute(
        path: RoutesNames.detail,
        builder: (context, state) {
          final args = state.extra as Map<String, dynamic>;
          return DetailPlaceView(
            place: args['place'] as Place,
            onToggleFavorite: args['onToggleFavorite'] as VoidCallback,
          );
        },
      ),
      GoRoute(
        path: RoutesNames.filter,
        builder: (context, state) => const FilterView(),
      ),
    ],
  );

  GoRouter get router => _router;
}
