// El MovieRepositorie llamara al datasource, ya que el repositorio
// nos permitira cambiar el datasource

import 'package:cinemapedia/domain/entities/movie.dart';

abstract class MoviesRepositorie {
  
  Future<List<Movie>> getNowPlaying({int page = 1});

}
