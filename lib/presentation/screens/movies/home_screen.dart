import 'package:cinemapedia/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';

class HomeScreen extends StatelessWidget {
  static const String name = 'home-screen';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: _HomeView(),

      // Este sera nuestra barra de navegacion
      bottomNavigationBar: CustomBottomNavigation(),
    );
  }
}

// Trasnfomamos a "StatefulWidget" aunque se podria hacer de diferentes maneras
// pero igual volvemos a cambiarlo por:
class _HomeView extends ConsumerStatefulWidget {
  const _HomeView();

  @override
  // cambiamos el state por "_HomeViewState"
  _HomeViewState createState() => _HomeViewState();
}

// y cambiamos el state por "ConsumerState"
class _HomeViewState extends ConsumerState<_HomeView> {
  // aqui vamos a llamar al ref, notifier, etc
  // este siempre trabaja con el "statefulwidget"
  @override
  void initState() {
    super.initState();

    // hacemos referencia al ref que es como nuestro puente
    // que nuestro "read" manda a llamar a la siguiente pagina
    ref.read(nowPlayingMoviesProvider.notifier).loadNextPage();
    ref.read(popularMoviesProvider.notifier).loadNextPage();

    ref.read(upcomingMoviesProvider.notifier).loadNextPage();
    ref.read(topRatedMoviesProvider.notifier).loadNextPage();

  }

  @override
  Widget build(BuildContext context) {
    
    final initialLoading = ref.watch(initialLoadingProvider);

    if(initialLoading) return const FullScreenLoader();

    
    // llamamos la nuevo provider que creamos, similar al que comentamos
    final slideShowMovies = ref.watch(moviesSlideshowProvider);

    final nowPlayingMovies = ref.watch(nowPlayingMoviesProvider);

    final popularMovies = ref.watch(popularMoviesProvider);

    final upcomingMovies = ref.watch(upcomingMoviesProvider);

    final topRatedMovies = ref.watch(topRatedMoviesProvider);

    // if (nowPlayingMovies.length == 0) return CircularProgressIndicator();

    // cambiaremos el "SingleChildScrollView" por el "" usando 'slivers'
    // Estos son comportamientos de los 'scrollviews' osea son widgets especiales

    return CustomScrollView(
      
      // Este 'sliviers' tiene la configuracion y de ser un sliver y estos slivers
      // son widgets que trabajan directamente con el scrollview
      slivers: [

        // Nuevo appbar con slivers
        const SliverAppBar(
          floating: true,

          flexibleSpace: FlexibleSpaceBar(
            title: CustomAppbar(),
          ),
        ),


        // Esta sera una lista de slivers
        SliverList(delegate: SliverChildBuilderDelegate(
          (context, index) {
            return Column(
              children: [
                // clase que de la parte superior, como el titulo y buscar
                // const CustomAppbar(),
          
                const SizedBox(height: 20,),

                // Carrusel de imagenes de prsentacion, en este caso pusimos 6
                MoviesSlideshow(
                  movies: slideShowMovies,
                ),
            
                // Nuestra lista de peliculas infinitas
                MovieHorizontalListview(
                  movies: nowPlayingMovies,
                  title: 'En cines',
                  subTitle: 'Lunes 20',
            
                  // El "read" se usa en funciones o "callbacks"
                  loadNextPage: () {
                    // El scroll es infinito pero las peliculas son repetidas, ajustaremos eso
                    ref.read(nowPlayingMoviesProvider.notifier).loadNextPage();
                  },
                ),
            
                MovieHorizontalListview(
                  movies: upcomingMovies,
                  title: 'Proximamente',
                  subTitle: 'En este mes',
            
                  // El "read" se usa en funciones o "callbacks"
                  loadNextPage: () {
                    // El scroll es infinito pero las peliculas son repetidas, ajustaremos eso
                    ref.read(upcomingMoviesProvider.notifier).loadNextPage();
                  },
                ),
            
                MovieHorizontalListview(
                  movies: popularMovies,
                  title: 'Populares',
                  // subTitle: '',
            
                  // El "read" se usa en funciones o "callbacks"
                  loadNextPage: () {
                    // El scroll es infinito pero las peliculas son repetidas, ajustaremos eso
                    ref.read(popularMoviesProvider.notifier).loadNextPage();
                  },
                ),
            
                MovieHorizontalListview(
                  movies: topRatedMovies,
                  title: 'Mejor calificadas',
                  subTitle: 'Este mes',
            
                  // El "read" se usa en funciones o "callbacks"
                  loadNextPage: () {
                    // El scroll es infinito pero las peliculas son repetidas, ajustaremos eso
                    ref.read(topRatedMoviesProvider.notifier).loadNextPage();
                  },
                ),

                const SizedBox(height: 25,)
            
              ],
            );
          },
          // Con esto vamos a controlarlo
          childCount: 1,
        )),
      ]
      
    );
  }
}

/*

Expanded(
          child: ListView.builder(
              itemCount: nowPlayingMovies.length,
              itemBuilder: (context, idx) {
                final movie = nowPlayingMovies[idx];
                return ListTile(
                  title: Text(movie.title),
                );
              }),
),

 */
