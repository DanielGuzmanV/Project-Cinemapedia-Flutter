// Aqui se va a definir los NowPlaying Provider, etc

import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// "StateNotifierProvider" notifica cuando cambia el estado
// le especificamos que  tiene que realizar poniendo todo dentro de <> 
final nowPlayingMoviesProvider = StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {


  final otherFectchMoreMovies = ref.watch(movieRepositoryProvider).getNowPlaying; 

  // retorna una instancia del MoviesNotifier
  // y vamos a proporcionar la funcion que necesita
  return MoviesNotifier(
    fectchMoreMovies: otherFectchMoreMovies
  );

},);

// Especificamos el tipo de funcion que queremos 
// Su objetivo es definir el caso de uso, ya que para cargar mas peliculas
// solo va a recibir esta funcion
typedef MovieCallback = Future<List<Movie>> Function({int page});


// El "stateNotifier" vera que tipo de estado va a mantener, en este caso
// sera un listado
// osea este sirve para manejar el estado de List Movie
// y lo que necesita realmente es el caso de uso para traer las peliculas
// Este mantendra el estado de peliculas
class MoviesNotifier extends StateNotifier<List<Movie>> {
  
  // con esto sabremos en que pagina estamos
  int currentPage = 0; 

  // constructor
  MovieCallback fectchMoreMovies;
  MoviesNotifier({
    required this.fectchMoreMovies,
  }): super([]);

  // Su objetivo sera realiza una modificacion en el state, que es un 
  // listado de movies
  Future<void> loadNextPage() async {

    // iremos incrementando para que no empieze en cero
    currentPage++;

    // Con esto tendremos las movies
    final List<Movie> movies = await fectchMoreMovies(page: currentPage);  

    // Aqui vamos a mandar todas las peliculas que queremos agregar
    // aqui cuando el estado cambie va a notificar
    state = [...state, ...movies];

  }

}
