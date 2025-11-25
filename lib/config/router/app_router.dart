import 'package:cinemapedia/presentation/screens/screens.dart';

import 'package:cinemapedia/presentation/views/views.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return HomeScreen(childView: child);
      },
      routes: [
        GoRoute(
          path: '/',
          // name: HomeScreen.name,
          builder: (context, state) => const HomeView(),
          routes: [
            GoRoute(
              path: 'movie/:id',
              name: MovieScreen.name,
              builder: (context, state) {
                final moviId = state.pathParameters['id'] ?? 'no-id';

                return MovieScreen(movieId: moviId);
              },
            ),
          ],
        ),
        GoRoute(
          path: '/favorites',
          // name: HomeScreen.name,
          builder: (context, state) => const FavoritiesView(),
        ),
      ],
    ),

    // RUTAS PADRE / HIJAS
    // // pantalla inicial
    // GoRoute(
    //   path: '/',
    //   name: HomeScreen.name,
    //   builder: (context, state) => const HomeScreen(childView: HomeView()),
    //   // rutas hijas
    //   routes: [
    //     GoRoute(
    //       path: 'movie/:id',
    //       name: MovieScreen.name,
    //       builder: (context, state) {
    //         final moviId = state.pathParameters['id'] ?? 'no-id';

    //         return MovieScreen(movieId: moviId);
    //       },
    //     ),
    //   ],
    // ),
  ],
);
