import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:obras_de_arte/data/models/artwork.dart';
import 'package:obras_de_arte/screens/detail/detail_screen.dart';
import 'package:obras_de_arte/screens/home/home.dart';
import 'package:obras_de_arte/screens/intro/intro_screen.dart';
import 'package:obras_de_arte/screens/splash/splash_screen.dart';

class Routes {
  static const String splash = "/";
  static const String intro = "/intro";
  static const String home = "/home";
  static const String details = '/details';

  static Route<dynamic> generateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => SplashScreen());
      case intro:
        return MaterialPageRoute(builder: (_) => IntroScreen());
      case home:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      // case details:
      //   final args = settings.arguments as ArtworkDetailScreenArguments;
      //   return MaterialPageRoute(
      //     builder: (_) => ArtworkDetailScreen(artwork: args.artwork),
      //   );
      default:
        return MaterialPageRoute(
          builder: (_) =>
              Scaffold(body: Center(child: Text('Rota não encontrada!'))), //retorna uma página de 404
        );
    }
  }
}

class ArtworkDetailScreenArguments {
  final Artwork artwork;
  ArtworkDetailScreenArguments(this.artwork);
}
