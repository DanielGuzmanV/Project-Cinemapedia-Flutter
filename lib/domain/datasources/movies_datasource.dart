// Definimos como queremos que sean los origenes de datos
// que sera una clase abstracta para evitar instancias
import 'package:cinemapedia/domain/entities/movie.dart';

abstract class MoviesDatasource {

  Future <List<Movie>> getNowPlaying({ int page = 1});

}
