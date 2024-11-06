import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final searchQueryProvider = StateProvider<String>((ref) => '',);

final searchedMoviesProvider = StateNotifierProvider <SearchedMoviesNotifier, List<Movie>> ((ref) {
  
  final movieRepository = ref.read(movieRepositoryProvider);

  return SearchedMoviesNotifier(
    searchMovies: movieRepository.searchMovies, 
    ref: ref
  );

},);

// Esto es una funcion personalisada
typedef SearchMovieCallback = Future<List<Movie>> Function(String query);

// esta clase tendra datos de una lista de movies
class SearchedMoviesNotifier extends StateNotifier<List<Movie>> {

final SearchMovieCallback searchMovies;
final Ref ref;

// constructor que tiene un estado inicial de un arreglo vacio
SearchedMoviesNotifier({
  required this.searchMovies,
  required this.ref,
}): super([]);

// Creamos un metodo 'future'
Future<List<Movie>> searchMoviesByQuery( String query) async {

  final List<Movie> movies = await searchMovies(query);
  ref.read(searchQueryProvider.notifier).update((state) => query);

  state = movies;
  return movies;

}


}