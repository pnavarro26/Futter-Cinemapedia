import 'package:flutter/material.dart';

import 'package:cinemapedia/config/router/app_router.dart';
import 'package:cinemapedia/config/theme/app_theme.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  await dotenv.load(
    fileName: ".env",
  ); // se establecen las variables de entorno para podelas usar en el resto de la app
  runApp(
    const ProviderScope(child: MainApp()),
  ); // implementa el riverpod provider
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig:
          appRouter, // la configuracion del router, ya sabe cual es la antalla inicial(raiz)
      debugShowCheckedModeBanner: false,
      theme: AppTheme().getTheme(),
    );
  }
}
