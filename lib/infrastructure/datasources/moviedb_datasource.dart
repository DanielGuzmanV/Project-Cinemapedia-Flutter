import 'package:cinemapedia/config/constants/environment.dart';
import 'package:cinemapedia/domain/datasources/movies_datasource.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/infrastructure/mappers/movie_mapper.dart';
import 'package:cinemapedia/infrastructure/models/moviedb/movie_details.dart';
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

  // Con esto vamos a optimizar y evitar repetir el codigo
  List<Movie> _jsonToMovies(Map<String, dynamic> json) {

    final movieDBResponse = MovieDbResponse.fromJson(json);

    // Este es nuestro listado de movies
    final List<Movie> movies = movieDBResponse.results

        // Este "where" nos servira para rendisar peliculas donde el poster no existe
        .where((moviedb) => moviedb.posterPath != 'no-poster')
        .map(
            // donde lo vamos a mapear
            ((moviedb) => MovieMapper.movieDBToEntity(moviedb)))
        .toList();

    return movies;
    
  }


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

    return _jsonToMovies(response.data);

  }
  
  // Con este resolvemos el erro por agregar el getPopular
  @override
  Future<List<Movie>> getPopular({int page = 1}) async {
  
  final response = await dio.get('/movie/popular',
      queryParameters: {
        'page': page
      }
    );

    return _jsonToMovies(response.data);
  }
  
  
  @override
  Future<List<Movie>> getUpcoming({int page = 1}) async {
  
  final response = await dio.get('/movie/upcoming',
      queryParameters: {
        'page': page
      }
    );

    return _jsonToMovies(response.data);
  
  }
  
  @override
  Future<List<Movie>> getTopRated({int page = 1}) async {
  
    final response = await dio.get('/movie/top_rated',
      queryParameters: {
        'page': page
      }
    );

    return _jsonToMovies(response.data);

  }
  
  @override
  Future<Movie> getMovieById(String id) async {

    // Retorna o una pelicula 
    final response = await dio.get('/movie/$id');
    
    // O retorna una excepcion
    if(response.statusCode != 200) throw Exception('Movie with id: $id not found');

    final movieDetails = MovieDetails.fromJson(response.data);

    final Movie movie = MovieMapper.movieDetailsToEntity(movieDetails);

    return movie; 
  }
  
  // Override del "searchMovie"
  @override
  Future<List<Movie>> searchMovies(String query) async {

    if( query.isEmpty ) return [];

    final response = await dio.get('/search/movie',
      queryParameters: {
        'query': query
      }
    );

    return _jsonToMovies(response.data);


  }
  
}

