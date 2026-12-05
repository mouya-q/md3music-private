import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform;
import 'package:material_ui/material_ui.dart';
import 'package:prism_ui/navigator.dart' show CardPageRoute;

import '../build_flags.dart';

/// Creates a page route with FlClash's Prism card transition on Android phones.
///
/// The Android-only gate keeps TV focus behavior, desktop navigation, and all
/// existing platform transitions intact. Special player routes and routes
/// whose callers need custom Hero choreography should continue using their
/// dedicated route classes instead of this helper.
Route<T> flClashPageRoute<T>({
  required WidgetBuilder builder,
  RouteSettings? settings,
}) {
  if (defaultTargetPlatform == TargetPlatform.android && !kTvBuild) {
    return CardPageRoute<T>(builder: builder, settings: settings);
  }
  return MaterialPageRoute<T>(builder: builder, settings: settings);
}
