import 'package:cinemapedia/domain/entities/movie.dart';

// Objetivo de este repositorio es poder cambiar el datasource facilmente
// Es basicamente igual al archivo "local_storage_datasource.dart" que esta en la carpeta "datasource"
abstract class LocalStorageRepository {

  Future<void> toggleFavorite(Movie movie);

  Future<bool> isMovieFavorite(int movieId);

  Future<List<Movie>> loadMovies({int limit = 10, offset = 0});

}