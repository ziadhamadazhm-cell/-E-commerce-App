import 'package:e_commerce_app/utilitles/routs.dart';
import 'package:e_commerce_app/views/screens/auth_screen.dart';
import 'package:e_commerce_app/views/screens/landing_page.dart';
import 'package:flutter/cupertino.dart';
/// This function handles navigation between app screens
Route<dynamic> onGenrated(RouteSettings settings) {
  switch (settings.name) {
    case AppRouts.AuthPageRoute:
      return CupertinoPageRoute(builder: (context) => const AuthScreen(),);

    default:
      return CupertinoPageRoute(builder: (context) => LandingPage());
  }
}
