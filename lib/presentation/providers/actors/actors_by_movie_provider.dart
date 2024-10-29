import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:cinemapedia/presentation/providers/actors/actors_repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


// creando el provider
final actorByMovieProvider = StateNotifierProvider < ActorsByMovieNotifier , Map<String, List<Actor>>> ((ref) {
  
  final actorsRepository = ref.watch( actorsRepositoryProvider );

  // pasamos la referencia de movieRepository
  return ActorsByMovieNotifier (getActors: actorsRepository.getActorsByMovie);
},);


// Funcio que regresa algo
typedef GetActorsCallback = Future<List<Actor>>Function( String movieId );

// ***********************************************************************
// clase "MovieMap"
class ActorsByMovieNotifier extends StateNotifier <Map<String, List<Actor>>> {

  final GetActorsCallback getActors;

  ActorsByMovieNotifier({
    required this.getActors
  }): super({});

  // Aqui se guarda en un cache en memoria
  Future<void> loadActors ( String movieId ) async {
    if( state[movieId] != null ) return;
    // Aqui vamos a pedir la pelicula
    final List<Actor> actors = await getActors(movieId);

    // Esta actualiza el estado 
    state = {...state, movieId: actors};
  }

}

