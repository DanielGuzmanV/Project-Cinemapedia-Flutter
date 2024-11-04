// El MovieRepositorie llamara al datasource, ya que el repositorio
// nos permitira cambiar el datasource

import 'package:cinemapedia/domain/entities/movie.dart';

abstract class MoviesRepositorie {
  
  Future<List<Movie>> getNowPlaying({int page = 1});

  // Tambien obtendremos las peliculas populares
  Future<List<Movie>> getPopular({int page = 1});

  Future<List<Movie>> getUpcoming({int page = 1});

  Future<List<Movie>> getTopRated({int page = 1});

  Future<Movie> getMovieById(String id);

  // busqueda
  Future<List<Movie>> searchMovies(String query);

}
