import 'package:flutter/material.dart';
import 'package:lumiere_fashion_app/features/discover_now/models/product.dart';
import 'package:lumiere_fashion_app/features/discover_now/pages/welcome_page.dart';
import 'package:lumiere_fashion_app/features/discover_now/pages/discovery_page.dart';
import 'package:lumiere_fashion_app/features/discover_now/pages/product_details_page.dart';

class RoutePaths {
  RoutePaths._();

  static const String welcome = '/';
  static const String discovery = '/discovery';
  static const String productDetails = '/product-details';
}

class AppRouter {
  AppRouter._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutePaths.welcome:
        return PageRouteBuilder(
          settings: settings,
          pageBuilder: (context, animation, secondaryAnimation) => const LumiereWelcomePage(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      
      case RoutePaths.discovery:
        return PageRouteBuilder(
          settings: settings,
          transitionDuration: const Duration(milliseconds: 600),
          pageBuilder: (context, animation, secondaryAnimation) => const LumiereDiscoveryPage(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(0.0, 1.0);
            const end = Offset.zero;
            const curve = Curves.easeInOutCubic;
            final tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
        );
      
      case RoutePaths.productDetails:
        final product = settings.arguments as Product;
        return PageRouteBuilder(
          settings: settings,
          transitionDuration: const Duration(milliseconds: 500),
          pageBuilder: (context, animation, secondaryAnimation) => LumiereProductDetailsPage(product: product),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            const begin = Offset(1.0, 0.0);
            const end = Offset.zero;
            const curve = Curves.easeInOutCubic;
            final tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
            return SlideTransition(
              position: animation.drive(tween),
              child: child,
            );
          },
        );
      
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
