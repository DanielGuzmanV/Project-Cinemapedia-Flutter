import 'package:cinemapedia/config/router/app_router.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/delegates/search_movie_delegate.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:go_router/go_router.dart';


class CustomAppbar extends ConsumerWidget {
  const CustomAppbar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final colors = Theme.of(context).colorScheme;
    final titleStyle = Theme.of(context).textTheme.titleMedium;

    return SafeArea(
      bottom: false,
      // Podemos usar el widget "container" para darle color a nuestro appbar
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: SizedBox(
      
          width: double.infinity,
          child: Row(
      
            children: [
      
              Icon(Icons.movie_creation_outlined, color: colors.primary),
              const SizedBox(width: 5,),
              Text('Cinemapedia', style: titleStyle,),
      
              const Spacer(),
      
              IconButton(onPressed: () {

                final movieRepository = ref.read(movieRepositoryProvider);
                // Con esto podremos "guardar" lo que buscamos
                final searchQuery = ref.read(searchQueryProvider);

                showSearch<Movie?>(
                  query: searchQuery,
                  context: context, 
                  // El delegate es el encargado de trabajar en la busqueda
                  // llamamos a esa clase en el archivo "search_movie_delegate.dart"
                  delegate: SearchMovieDelegate(
                    // Tambien podemos hacerlo de otra manera
                    // searchMovies: (query) => movieRepository.searchMovies(query)
                    //TODO: actualizamos para el llamado para que "guarde" la busqueda
                    // searchMovies: movieRepository.searchMovies,
                    searchMovies: (query) {
                      ref.read(searchQueryProvider.notifier).update((state) => query,);
                      return movieRepository.searchMovies(query);
                    },
                  )

                ).then((movie) {
                  if(movie == null )return;
                  // Con esto entramos a la pelicula
                  context.push('/movie/${movie.id}');
                });
              }, 

                icon: const Icon(Icons.search),

              ),
      
      
            ],
      
          ),
          
        ),
      ),
    );
  }
}