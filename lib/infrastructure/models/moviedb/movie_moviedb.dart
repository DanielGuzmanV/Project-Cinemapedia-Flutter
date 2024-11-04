class MovieMovieDB {

  final bool adult;
  final String backdropPath;
  final List<int> genreIds;
  final int id;

  // Se cambio a un string el "originalLanguage"
  final String originalLanguage;
  final String originalTitle;
  final String overview;
  final double popularity;
  final String posterPath;
  final DateTime? releaseDate;
  final String title;
  final bool video;
  final double voteAverage;
  final int voteCount;

  MovieMovieDB({
    required this.adult,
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
    required this.voteCount,
  });

  factory MovieMovieDB.fromJson(Map<String, dynamic> json) => MovieMovieDB(
        
        // tambien modificamos si no viene la pelicula para adultos
        adult: json["adult"] ?? false,

        // No todas las peliculas tienen el "backdrop_path" asi que modificamos eso:
        backdropPath: json["backdrop_path"] ?? '',
        genreIds: List<int>.from(json["genre_ids"].map((x) => x)),
        id: json["id"],

        // Se modifico la variable "originalLanguage"
        originalLanguage: json["original_language"] ?? '',
        originalTitle: json["original_title"] ?? '',

        // igual el "overview" no todos lo tienen y modificamos:
        overview: json["overview"] ?? '',
        popularity: json["popularity"]?.toDouble() ?? 0,

        // igualmente no todas tienen el "poster_path" y igual modificamos eso:
        posterPath: json["poster_path"] ?? '',

        // TODO: Se tiene un error en esta parte
        releaseDate: json["release_date"] != null && json["release_date"].toString().isNotEmpty
        ? DateTime.parse(json["release_date"])
        : null,

        // Manejamos con cada una de las posibles excepciones
        title: json["title"] ?? 'No Title',
        video: json["video"] ?? false,
        voteAverage: json["vote_average"]?.toDouble() ?? 0,
        voteCount: json["vote_count"] ?? 0, 
      );

  Map<String, dynamic> toJson() => {
        "adult": adult,
        "backdrop_path": backdropPath,
        "genre_ids": List<dynamic>.from(genreIds.map((x) => x)),
        "id": id,

        // Nuevamente modificamos el "original_language"
        "original_language": originalLanguage,
        "original_title": originalTitle,
        "overview": overview,
        "popularity": popularity,
        "poster_path": posterPath,
        "release_date": (releaseDate != null)
        ? "${releaseDate!.year.toString().padLeft(4, '0')}-${releaseDate!.month.toString().padLeft(2, '0')}-${releaseDate!.day.toString().padLeft(2, '0')}"
        : null,
        
        "title": title,
        "video": video,
        "vote_average": voteAverage,
        "vote_count": voteCount,
      };
}

// borramos los enums y su clase