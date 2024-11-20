// Forma de organizar los importaciones
// Primero van los paquetes de terceros (las dependencias entre otros)
// Segundo las implementaciones (archivos propios del proyecto)

import 'package:animate_do/animate_do.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/movies/movie_info_provider.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Lo convertimos en un "StatefulWidget"
class MovieScreen extends ConsumerStatefulWidget {
  static const String name = 'movie-screen';
  final String movieId;

  const MovieScreen({
    super.key,
    required this.movieId,
  });

  @override
  MovieScreenState createState() => MovieScreenState();
}

class MovieScreenState extends ConsumerState<MovieScreen> {
  @override
  void initState() {
    super.initState();

    ref.read(movieInfoProvider.notifier).loadMovie(widget.movieId);
    ref.read(actorByMovieProvider.notifier).loadActors(widget.movieId);
  }

  @override
  Widget build(BuildContext context) {
    final Movie? movie = ref.watch(movieInfoProvider)[widget.movieId];

    if (movie == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(
            strokeWidth: 2,
          ),
        ),
      );
    }

    return Scaffold(
      body: CustomScrollView(
        physics: const ClampingScrollPhysics(),
        slivers: [
          _CustomSliverAppBar(movie: movie),
          SliverList(
              delegate: SliverChildBuilderDelegate(
            (context, index) => _MovieDetails(movie: movie),
            childCount: 1,
          ))
        ],
      ),
    );
  }
}

// Descripcion de la pelicula
class _MovieDetails extends StatelessWidget {
  final Movie movie;
  const _MovieDetails({
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final textStyle = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Imagen de la descripcion
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  movie.posterPath,
                  width: size.width * 0.3,
                ),
              ),

              const SizedBox(
                width: 10,
              ),

              // Descripcion
              SizedBox(
                width: (size.width - 40) * 0.7,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(movie.title, style: textStyle.titleLarge),
                    Text(movie.overview)
                  ],
                ),
              )
            ],
          ),
        ),

        Padding(
          padding: const EdgeInsets.all(8),
          child: Wrap(
            children: [
              ...movie.genreIds.map((gender) => Container(
                    margin: const EdgeInsets.only(right: 10),
                    child: Chip(
                      label: Text(gender),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)),
                    ),
                  ))
            ],
          ),
        ),

        // TODO: Mostrar los actores de la pelicula
        _ActorsByMovie(movieId: movie.id.toString()),

        const SizedBox(
          height: 50,
        ),
      ],
    );
  }
}

// *****************************************************************
// Nombre y foto de los actores
class _ActorsByMovie extends ConsumerWidget {
  final String movieId;

  const _ActorsByMovie({required this.movieId});

  @override
  Widget build(BuildContext context, ref) {
    final actorsByMovie = ref.watch(actorByMovieProvider);

    if (actorsByMovie[movieId] == null) {
      return const CircularProgressIndicator(
        strokeWidth: 2,
      );
    }

    final actors = actorsByMovie[movieId]!;

    return SizedBox(
      height: 300,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: actors.length,
          itemBuilder: (context, idx) {
            final actor = actors[idx];

            return Container(
              padding: const EdgeInsets.all(8.0),
              width: 135,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Foto del actor
                  FadeInRight(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        actor.profilePath,
                        height: 180,
                        width: 135,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  // Nombre del actor
                  const SizedBox(
                    height: 5,
                  ),

                  Text(
                    actor.name,
                    maxLines: 2,
                  ),
                  Text(
                    actor.character ?? '',
                    maxLines: 2,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        overflow: TextOverflow.ellipsis),
                  ),
                ],
              ),
            );
          }),
    );
  }
}

// -------------------------------------------------------------->

//Creamos una variable booleano para el corazon de favoritos para ver si esta o no en favoritos
// Donde emite un valor booleano y pide un entero como argumento

final isFavoriteProvider = FutureProvider.family.autoDispose((ref, int movieId) {
  // Primero realizaremos una consulta a la base de datos para verificar
  // Si el id esta en favoritos
  final localStorageRepository = ref.watch(localStorageRepositoryProvider);

  // Aqui retornamos un future:
  return localStorageRepository.isMovieFavorite(movieId);
});

// -------------------------------------------------------------->

// Lo transformamos en un "ConsumerWidget"
class _CustomSliverAppBar extends ConsumerWidget {
  final Movie movie;

  const _CustomSliverAppBar({
    required this.movie,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    // Con esto construiremos el icono de favorite
    final isFavoriteFuture = ref.watch(isFavoriteProvider(movie.id));
    // ``````````````````````````````````````````````````````````````

    final size = MediaQuery.of(context).size;

    return SliverAppBar(
      backgroundColor: Colors.black,
      expandedHeight: size.height * 0.7,
      foregroundColor: Colors.white,

      // TODO: Boton para seleccionar una pelicula favorita
      actions: [
        IconButton(
            onPressed: () {

              // ---------------------------------------------------->
              // Aqui realizamos la implementacion para los favoritos
              ref.watch(localStorageRepositoryProvider)
              .toggleFavorite(movie);

              // Con esto podremos cambiar en tiempo real el icono
              ref.invalidate(isFavoriteProvider(movie.id));
              // ````````````````````````````````````````````````````

            },

            // -------------------------------------------------------------->
            icon: isFavoriteFuture.when(
              loading: () => const CircularProgressIndicator(strokeAlign: 2),
              data: (isFavorite) => isFavorite
                  ? const Icon(Icons.favorite_rounded, color: Colors.red)
                  : const Icon(Icons.favorite_border),
              error: (_, __ ) => throw UnimplementedError(),
            ))
            // ``````````````````````````````````````````````````````````````
      ],

      // -------------------------------------------------------------

      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
        // title: Text(
        //   movie.title,
        //   style: const TextStyle(fontSize: 20, color: Colors.white),
        //   textAlign: TextAlign.start,
        // ),
        background: Stack(
          children: [
            // Img de fondo
            SizedBox.expand(
              child: Image.network(
                movie.posterPath,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress != null) return const SizedBox();
                  return FadeIn(child: child);
                },
              ),
            ),

            // Gradiente en la parte superior derecha
            const _CustomGradient(
                // Con esto agregamos realmente el gradiente
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                stops: [
                  0.0,
                  0.2
                ],
                color: [
                  Colors.black87,
                  Colors.transparent,
                ]),

            // Gradiente en la parte inferior
            const _CustomGradient(
                // Con esto agregamos realmente el gradiente
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.8, 1.0],
                color: [Colors.transparent, Colors.black54]),

            // Gradiente en la parte superior izquierda
            const _CustomGradient(
                begin: Alignment.topLeft,
                stops: [0.0, 0.2],
                color: [Colors.black87, Colors.transparent])
          ],
        ),
      ),
    );
  }
}

class _CustomGradient extends StatelessWidget {
  final AlignmentGeometry begin;
  final AlignmentGeometry end;
  final List<double> stops;
  final List<Color> color;

  const _CustomGradient({
    this.begin = Alignment.centerLeft,
    this.end = Alignment.centerRight,
    required this.stops,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: DecoratedBox(
          decoration: BoxDecoration(
              gradient: LinearGradient(

                  // Con esto agregamos realmente el gradiente
                  begin: begin,
                  end: end,
                  stops: stops,
                  colors: color))),
    );
  }
}
