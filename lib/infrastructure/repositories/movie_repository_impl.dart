
import 'package:cinemapedia/domain/datasources/movies_datasource.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/domain/repositories/movies_repositorie.dart';

// Se realizo todo esto, para que facilmente podamos cambiar los origenes de datos
// pero cuando estemos con los providers de riverpod simplemente llamamos a esta 
// implementacion que ya tendra su datasource
class MovieRepositoryImpl extends MoviesRepositorie {
  
  // Realizaremos la implementacion donde llamaremos al "datasource"
  // para que llame al "getNowPlaying"
  final MoviesDatasource datasource;
  MovieRepositoryImpl(this.datasource);
  
  // realizamos la implementacion del repository
  @override
  Future<List<Movie>> getNowPlaying({int page = 1}) {
    
    return datasource.getNowPlaying(page: page);
  }
  
  @override
  Future<List<Movie>> getPopular({int page = 1}) {
  
    return datasource.getPopular(page: page);

  }
  
  @override
  Future<List<Movie>> getTopRated({int page = 1}) {
  
  return datasource.getTopRated(page: page);
  
  }
  
  @override
  Future<List<Movie>> getUpcoming({int page = 1}) {
  
    return datasource.getUpcoming(page: page);

  }
  
  // Esto manda la informacion de la pelicula
  @override
  Future<Movie> getMovieById(String id) {
    return datasource.getMovieById(id);
  }
  
  @override
  Future<List<Movie>> searchMovies(String query) {
    return datasource.searchMovies(query);

  }
}