// Importamos el paquete de "isar"
import 'package:isar/isar.dart';

// Agregamos el "part" donde nos saldra error al principio
// y luego agregamos el id y ejecutamos lo siguiente
// "flutter pub run build_runner build" en la terminal 
// ya con esto no nos saldra error y nos creara un nuevo archivo
// llamado "movie.g.dart"
part 'movie.g.dart';

@collection
class Movie {
  Id? isarId;

  final bool adult;
  final String backdropPath;
  final List<String> genreIds;
  final int id;
  final String originalLanguage;
  final String originalTitle;
  final String overview;
  final double popularity;
  final String posterPath;
  final DateTime releaseDate;
  final String title;
  final bool video;
  final double voteAverage;
  final int voteCount;

  Movie(
      {required this.adult,
      required this.backdropPath,
      required this.genreIds,
      required this.id,
      required this.originalLanguage,
      required this.originalTitle,
      required this.overview,
      required this.popularity,
      required this.posterPath,
      required this.releaseDate,
      required this.title,
      required this.video,
      required this.voteAverage,
      required this.voteCount});
}
