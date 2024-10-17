import 'package:cinemapedia/config/constants/environment.dart';
import 'package:cinemapedia/domain/datasources/movies_datasource.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/infrastructure/mappers/movie_mapper.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/moviedb_response.dart';
import 'package:dio/dio.dart';

class MoviedbDatasource extends MoviesDatasource {
  // Aqui implementaremos el dio que es nuestro cliente de peticiones http
  final dio = Dio(BaseOptions(
    // El "baseUrl" significa que cuando usemos la instancia de dio todas las
    // peticiones tendran esa base del URL precargada o preconfigurada
    baseUrl: 'https://api.themoviedb.org/3',

    // Estos seran los parametros que tendra nuestra "baseUrl"
    queryParameters: {
      'api_key': Environment.theMoviedbKEy,
      'language': 'es-MX'
    }

  ));

  // Implementamos lo que el "datasource" nos pida
  // Es una forma para obtener las peliculas que estan en el cine
  @override
  Future<List<Movie>> getNowPlaying({int page = 1}) async {
    // Vamos a realizar peticiones http con dio (es un gestor de peticiones http)
    // intalaremos esa depencia

    // Realizamos la implementacion de "getNowPlaying" 
    // donde pondremos la ruta en el http que "/movie/now_playing"
    // Ahora debemos convertir esta data 
    final response = await dio.get('/movie/now_playing',
      queryParameters: {
        'page': page
      }
    );

    final movieDBResponse = MovieDbResponse.fromJson(response.data);
    
    // Este es nuestro listado de movies
    final List<Movie> movies = movieDBResponse.results
    
    // Este "where" nos servira para rendisar peliculas donde el poster no existe
    .where((moviedb) => moviedb.posterPath != 'no-poster')
    .map(
      // donde lo vamos a mapear
      ((moviedb) => MovieMapper.movieDBToEntity(moviedb))
    ).toList(); 

    return movies;
  }
}
