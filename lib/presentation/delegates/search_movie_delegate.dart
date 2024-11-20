import 'dart:async';

import 'package:animate_do/animate_do.dart';
import 'package:cinemapedia/config/helpers/human_formats.dart';
import 'package:flutter/material.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
// -------------------------------------------------->
// En este archivo realizamos la busqueda de peliculas
// ```````````````````````````````````````````````````
typedef SearchMoviesCallback = Future<List<Movie>> Function(String query);

// agregamos los 4 override
class SearchMovieDelegate extends SearchDelegate<Movie?> {
  final SearchMoviesCallback searchMovies;
  List<Movie> initialMovies;

  // Le indicamos que tipo de dato es:
  StreamController<List<Movie>> debouncedMovies = StreamController.broadcast();
  StreamController<bool> isLoadingStream = StreamController.broadcast();
  
  Timer? _debounceTimer;

  // Constructor de nuestra clase
  SearchMovieDelegate({
    required this.searchMovies,
    required this.initialMovies,
  }): super(
    searchFieldLabel: 'Buscar peliculas',
    textInputAction: TextInputAction.done
    );

  // Esto nos permitira cerrar el "stream" definitivamente
  // lo llamamos cuando ya no usamos el delegate
  void clearStreams() {
    debouncedMovies.close();
  }

  // Con esta funcion podremos buscar las peliculas sin realizar muchas peticiones http
  void _onQueryChanged(String query) {

    // con esto va a girar
    isLoadingStream.add(true);

    // Esto nos servirar para cancelarlo
    if (_debounceTimer?.isActive ?? false) _debounceTimer!.cancel();

    // Aqui realizamos la peticion http
    _debounceTimer = Timer(const Duration(milliseconds: 500), () async {
      // if(query.isEmpty) {
      //   debouncedMovies.add([]);
      //   return;
      // }

      final movies = await searchMovies(query);

      // con esto evitamos la doble peticion http:
      initialMovies = movies;

      // Se soluciono el error cuando se borraba el texto y se salia rapido del search 
      if(!debouncedMovies.isClosed) debouncedMovies.add(movies);

      // con esto se detendra el giro
      isLoadingStream.add(false);

    });
  }

  Widget buildResultsAndSuggestions () {
    
    // Esto realiza las peticiones "http"
    return StreamBuilder(
      initialData: initialMovies,

      // future: searchMovies(query),
      stream: debouncedMovies.stream,
      builder: (context, snapshot) {
        // regresara una lista vacia
        final movies = snapshot.data ?? [];

        return ListView.builder(
          itemCount: movies.length,
          itemBuilder: (context, idx) {
            final movie = movies[idx];

            // Llamamos a la clase privada de "_MovieItem"
            return _MovieItem(
              movie: movie,

              // Tambien llamamos aqui al "clearStreams"
              // Pero tendriamos un error que tenemos que resolver
              onMovieSelected: (context, movie) {
                clearStreams();
                close(context, movie);
              },
            );

            // return ListTile(title: Text(movie.title));
          },
        );
      },
    );

  }

  // Se cambion el texto del buscador
  // @override
  // String get searchFieldLabel => 'Buscar pelicula';

  // TODO: override de Actions
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [

      StreamBuilder(
        initialData: false,
        stream: isLoadingStream.stream, 
        builder: (context, snapshot) {
          if(snapshot.data ?? false) {
            
            return SpinPerfect(
              duration: const Duration(seconds: 1),
              spins: 10,
              infinite: true,
              child: IconButton(
                onPressed: () => query = '', 
                icon: const Icon(Icons.refresh_rounded)
              ),
            );

          }

            return FadeIn(
              animate: query.isNotEmpty,
              child: IconButton(
                onPressed: () => query = '', 
                icon: const Icon(Icons.clear)
              ),
            );

        }

      ),
      
      
      
      

    ];
  }

  // TODO: override de Leading
  // Se agrego el icono para volver atras
  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
        onPressed: () {
          // Llamamos al "clearStreams" en el "Leading"
          clearStreams();
          close(context, null);
        },
        icon: const Icon(Icons.arrow_back_ios_new_rounded));
  }

  // TODO: override de Results
  @override
  Widget buildResults(BuildContext context) {

    return buildResultsAndSuggestions();
  }

  // TODO: override de Suggestions
  @override
  Widget buildSuggestions(BuildContext context) {
    // Esto siempre se estara llamando o emitiendo cuando se toque una tecla
    _onQueryChanged(query);

    return buildResultsAndSuggestions();
  }
}

// Clase privada para poner img y description que tiene dos parametros
class _MovieItem extends StatelessWidget {
  final Movie movie;

  // Con esto podremos seleccionar la pelicula
  final Function onMovieSelected;

  const _MovieItem({
    required this.movie,
    required this.onMovieSelected,
  });

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;
    final varSize = MediaQuery.of(context).size;

    // Con esto podremos seleccionar a la pelicula
    return GestureDetector(
      onTap: () {
        // con esto seleccionamos a la pelicula pero no entramos
        onMovieSelected(context, movie);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          children: [
            // Image
            SizedBox(
              width: varSize.width * 0.2,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  movie.posterPath,
                  loadingBuilder: (context, child, loadingProgress) =>
                      FadeIn(child: child),
                ),
              ),
            ),

            const SizedBox(
              width: 10,
            ),

            // Description
            SizedBox(
              width: varSize.width * 0.7,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    movie.title,
                    style: textStyle.titleMedium,
                  ),
                  (movie.overview.length > 100)
                      ? Text('${movie.overview.substring(0, 100)}...')
                      : Text(movie.overview),
                  Row(
                    children: [
                      Icon(Icons.star_half_rounded,
                          color: Colors.yellow.shade800),
                      const SizedBox(width: 5),
                      Text(
                        HumanFormats.number(movie.voteAverage, 1),
                        style: textStyle.bodyMedium!
                            .copyWith(color: Colors.yellow.shade900),
                      )
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
