import 'package:flutter/material.dart';
import 'package:nobo_kormo/career_compass_page.dart';
import 'package:nobo_kormo/mart_page/mart.dart';
import 'package:nobo_kormo/resource_page.dart';
import 'homepage.dart';
import 'filter_page.dart';


class AppRoutes {
  static const String home = '/';
  static const String careerCompass = '/career_compass';
  static const String mart = '/mart';
  static const String resources ='/resources';
  static const String filter_page='/filter_page';



  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case careerCompass:
        return MaterialPageRoute(builder: (_) => const CareerCompassPage());
        return MaterialPageRoute(builder: (_) => const MartPage());
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text("404 Page Not Found")),
          ),
        );
    }
  }
}
