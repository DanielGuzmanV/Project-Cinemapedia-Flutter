import 'package:cinemapedia/domain/datasources/local_storage_datasource.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

// Esta clase extiende del archivo "local_storage_datasource.dart"
// de la carpeta "domain/datasource"
class IsarDatasource extends LocalStorageDatasource {

  // Es como una variable de tipo 'Isa'
  late Future<Isar> db;

  // Constructor
  IsarDatasource() {
    db = openDb();
  }
  
  // Funcion para abrir la base de datos
  Future<Isar> openDb() async {

    final dir = await getApplicationDocumentsDirectory();

    // Si no hay una instancia realizara el Return
    if(Isar.instanceNames.isEmpty ) {
      return await Isar.open( [MovieSchema], directory: dir.path, inspector: true,);
    }

    return Future.value(Isar.getInstance());

  }

  ////////////////////////////////////////////////////////////
  // ---> Los 'override' de la clase: <--- \\
  
  // Verificamos si la pelicula existe por el ID:
  // osea verificar si esta en favoritos
  @override
  Future<bool> isMovieFavorite(int movieId) async {
    final isar = await db;

    final Movie? isFavoriteMovie = await isar.movies
    .filter()
    .idEqualTo(movieId)
    .findFirst();

    return isFavoriteMovie != null;
  
  }
  
  // ------------------------------------------------------------
  
  // Override para saber si esta en favoritos o no y cambiarlo
  @override
  Future<void> toggleFavorite(Movie movie) async {
    final isar = await db;

    // Con esto vemos si esta en favoritos para insertarlo o para borrarlo
    // osea si existe
    final favoriteMovie = await isar.movies
      .filter()
      .idEqualTo(movie.id)
      .findFirst();  

    // Aqui verificamos si esta o no:
    if(favoriteMovie != null) {
      // Si no esta lo borramos
      isar.writeTxnSync(() => isar.movies.deleteSync( favoriteMovie.isarId! ));
      return;
    }
    // Si esta lo insertamos
    isar.writeTxnSync(() => isar.movies.putSync(movie));

  }

  // ------------------------------------------------------------


  // Con esto tendremos todo paginado
  @override
  Future<List<Movie>> loadMovies({int limit = 10, offset = 0}) async {
    final isar = await db;

    return isar.movies
      .where()
      .offset(offset)
      .limit(limit)
      .findAll();
  }

  
}