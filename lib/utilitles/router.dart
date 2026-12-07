import 'package:e_commerce_app/utilitles/routs.dart';
import 'package:e_commerce_app/views/screens/auth_pages/forget_pass_page.dart';
import 'package:e_commerce_app/views/screens/home_pages/home.dart';
import 'package:e_commerce_app/views/screens/landing_page.dart';
import 'package:flutter/cupertino.dart';

import '../root/root.dart';
import '../views/screens/auth_pages/auth_screen.dart';

/// This function handles navigation between app screens
Route<dynamic> onGenrated(RouteSettings settings) {
  switch (settings.name) {
    case AppRouts.AuthPageRoute:
      return CupertinoPageRoute(
        builder: (context) => const AuthScreen(),
        // Pass the current route settings to preserve route name and arguments
        settings:settings

      );
    case AppRouts.ForgetPassPageRoute:
      return CupertinoPageRoute(
        builder: (context) => ForgetPassPage(),
        settings: settings,

      );
    case AppRouts.Root:
      return CupertinoPageRoute(
        builder: (context) => RootScreen(),
        settings: settings,
      );
    case AppRouts.Home:
      return CupertinoPageRoute(
        builder: (context) => Home(),
        settings: settings,
      );

    default:
      return CupertinoPageRoute(
        builder: (context) => LandingPage(),
        settings: settings,
      );
  }
}
