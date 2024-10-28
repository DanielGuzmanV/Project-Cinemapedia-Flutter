import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


// creando el provider
final movieInfoProvider = StateNotifierProvider <MovieMapNotifier, Map<String, Movie>> ((ref) {
  
  final movieRepository = ref.watch( movieRepositoryProvider);

  // pasamos la referencia de movieRepository
  return MovieMapNotifier(getMovie: movieRepository.getMovieById);
},);


// Funcio que regresa algo
typedef GetMovieCallback = Future<Movie>Function( String movieId );

// clase "MovieMap"
class MovieMapNotifier extends StateNotifier <Map<String, Movie>> {

  final GetMovieCallback getMovie;

  MovieMapNotifier({
    required this.getMovie
  }): super({});

  // Aqui se guarda en un cache en memoria
  Future<void> loadMovie ( String movieId ) async {
    if( state[movieId] != null ) return;
    print('realizando peticion http');
    // Aqui vamos a pedir la pelicula
    final movie = await getMovie(movieId);

    // Esta actualiza el estado 
    state = {...state, movieId: movie};
  }

}

