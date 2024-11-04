// Definimos como queremos que sean los origenes de datos
// que sera una clase abstracta para evitar instancias
import 'package:cinemapedia/domain/entities/movie.dart';

abstract class MoviesDatasource {

  Future <List<Movie>> getNowPlaying({ int page = 1});

  // Con este future obtendremos las peliculas populares
  Future<List<Movie>> getPopular({int page = 1});

  Future<List<Movie>> getUpcoming({int page = 1});

  Future<List<Movie>> getTopRated({int page = 1});

  // No realizamos la implementacion, simplemente definimos como va a lucir
  Future<Movie> getMovieById( String id );

  // busqueda
  Future<List<Movie>> searchMovies (String query);

}
