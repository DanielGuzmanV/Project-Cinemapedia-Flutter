import 'package:cinemapedia/presentation/views/views.dart';
import 'package:cinemapedia/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  static const String name = 'home-screen';
  final int pageIndex;

  const HomeScreen({
    super.key,
    required this.pageIndex
  });

  // Creamos una lista de widgets
  final viewRoutes = const <Widget>[
    HomeView(),
    SizedBox(),
    FavoritesView(),
  ];
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Con esto evitamos la reconstruccion de los widgets
      body: IndexedStack(
        index: pageIndex,
        children: viewRoutes,
      ),

      // Este sera nuestra barra de navegacion
      bottomNavigationBar: CustomBottomNavigation(currentIndex: pageIndex,),
    );
  }
}

// La clase "_HomeView" sera llevada a otro archivo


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
