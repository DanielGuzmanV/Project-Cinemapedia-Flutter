import 'package:cinemapedia/presentation/views/views.dart';
import 'package:go_router/go_router.dart';
import 'package:cinemapedia/presentation/screens/screens.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [

    // Rutas de ShellRoute

    ShellRoute(
      builder: (context, state, child) {
        return HomeScreen(childView: child);
      },

      routes: [

        GoRoute(
          path: '/',
          builder: (context, state) {
            return const HomeView();
          },

          routes: [
            GoRoute(
              path: 'movie/:id',
              name: MovieScreen.name,
              builder: (context, state) {
                final movieId = state.pathParameters['id'] ?? 'no-id';
                  return MovieScreen(movieId: movieId);
              },
            ),
          ]
        ),

        GoRoute(
          path: '/Favorites',
          builder: (context, state) {
            return const FavoritesView();
          },
        )

      ]
    ),



    // Rutas de GoRouter
    // GoRoute(
    //   path: '/',
    //   name: HomeScreen.name,
    //   builder: (context, state) => const HomeScreen(childView: HomeView(),),

    //   // con esto podremos volver a la pantalla principal
    //   // aunque hagamos un refresh de la app
    //   routes: [
    //     GoRoute(
    //       path: 'movie/:id',
    //       name: MovieScreen.name,
    //       builder: (context, state) {
    //         final movieId = state.pathParameters['id'] ?? 'no-id';

    //         return MovieScreen(movieId: movieId);
    //       },
    //     ),
    //   ]
    // ),


  ]
);