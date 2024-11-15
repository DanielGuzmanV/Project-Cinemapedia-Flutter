import 'package:cinemapedia/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  static const String name = 'home-screen';
  final Widget childView;

  const HomeScreen({
    super.key,
    required this.childView,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: childView,

      // Este sera nuestra barra de navegacion
      bottomNavigationBar: CustomBottomNavigation(),
    );
  }
}

// Llevamos toda la clase privada de HomeView a otro archivo:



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
