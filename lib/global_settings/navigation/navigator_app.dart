// Обновленный NavigatorApp
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:summer_school_surf/global_settings/navigation/routes_names.dart';

import '../../domain/place/place.dart';

abstract class NavigatorApp {
  static void pushTutorial(BuildContext context) {
    context.push(RoutesNames.tutorial);
  }

  static void goTutorial(BuildContext context) {
    context.go(RoutesNames.tutorial);
  }

  static void goHub(BuildContext context) {
    context.go(RoutesNames.hub);
  }

  static void pushRegistration(BuildContext context) {
    context.push(RoutesNames.registration);
  }

  static void goRegistration(BuildContext context) {
    context.go(RoutesNames.registration);
  }

  static void pushPlaceDetail(BuildContext context, Place place, VoidCallback onToggleFavorite) {
    context.push(
      RoutesNames.detail,
      extra: {
        'place': place,
        'onToggleFavorite': onToggleFavorite,
      },
    );
  }

  static Future<String?> pushFilter(BuildContext context) async {
    return await context.push<String?>(RoutesNames.filter);
  }

  static void popWithFilter(BuildContext context, String? selectedType) {
    context.pop(selectedType);
  }


}
