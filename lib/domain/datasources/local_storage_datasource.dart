
import 'package:cinemapedia/domain/entities/movie.dart';

// El primer paso
abstract class LocalStorageDatasource {

  // Implementacion de los 3 metodos
  Future<void> toggleFavorite (Movie movie);

  Future<bool> isMovieFavorite (int movieId);

  Future <List<Movie>> loadMovies ({int limit = 10, offset = 0});

}