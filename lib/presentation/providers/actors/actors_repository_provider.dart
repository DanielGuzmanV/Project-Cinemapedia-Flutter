// Esto no sera modificado nunca MAS y sera un provider de solamente lectura
// Este archivo creara la instancia del archivo "MovieRepositoryImp"
import 'package:cinemapedia/infrastructure/datasources/actor_moviedb_datasource.dart';
import 'package:cinemapedia/infrastructure/repositories/actor_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Este es un provider de solo lectura que sera inmutable
// su objetivo es proporcionar a todos los demas providers la informacion
// necesaria para que puedan consultar la informacion de "MovieRepositoryImpl"
final actorsRepositoryProvider = Provider((ref) {
  // Este "MoviedbDatasource()" es para que funcione "movieRepositoryProvider" y
  // este sera el corazon de todo lo que estamos haciendo
  return ActorRepositoryImpl( ActorMoviedbDatasource() );
});
