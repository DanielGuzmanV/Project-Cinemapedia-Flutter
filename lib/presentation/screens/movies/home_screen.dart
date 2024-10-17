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
  }

  @override
  Widget build(BuildContext context) {

    // llamamos la nuevo provider que creamos, similar al que comentamos
    final slideShowMovies = ref.watch(moviesSlideshowProvider);

    final nowPlayingMovies = ref.watch(nowPlayingMoviesProvider);

    // if (nowPlayingMovies.length == 0) return CircularProgressIndicator();

    return Column(
      children: [

        const CustomAppbar(),

        MoviesSlideshow(movies: slideShowMovies,),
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
        
      ],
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











