import 'package:cinemapedia/config/constants/environment.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_providers.dart';
import 'package:cinemapedia/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends StatelessWidget {
  static const String name = 'home-screen';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
        body: const _HomeView());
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
    final nowPlayingMovies = ref.watch(nowPlayingMoviesProvider);

    // if (nowPlayingMovies.length == 0) return CircularProgressIndicator();

    return Column(
      children: [


        CustomAppbar(),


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
        
      ],
    );
  }
}
