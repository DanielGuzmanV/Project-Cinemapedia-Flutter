import 'package:flutter/material.dart';

import 'package:cinemapedia/config/router/app_router.dart';
// Importacion del "dotenv"
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:cinemapedia/config/theme/app_theme.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Convertirmos nuestro main principal en un future, para poder usar nuestro ".env"
// donde esta el key de nuestra api, tambien tenemos que importarlo
Future<void> main() async {

  await dotenv.load(fileName: '.env');

  // Configuracion de la dependencia de "flutter_riverpod"
  runApp(

    // Este contendra la referencia a nuestros providers de riverpod
    const ProviderScope(child: MainApp())
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
      theme: AppTheme().getTheme(),
    );

  }
}
