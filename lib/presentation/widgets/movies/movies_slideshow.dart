import 'package:animate_do/animate_do.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:flutter/material.dart';

class MoviesSlideshow extends StatelessWidget {

  final List<Movie> movies;
  
  const MoviesSlideshow({
    super.key, 
    required this.movies
  });

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;

    return SizedBox(

      height: 210,
      width: double.infinity,
      child: Swiper(
        // con esto configuramos el tamaño de las pantallas del carrusel
        viewportFraction: 0.8,
        scale: 0.8,
        autoplay: true,

        // Con esto podremos agregar iconos, como ser circulos, lineas, 
        // con esto podremos hacerlo directamente "SwiperPagination"
        // pero con para personalizarlo usamos:
        pagination: SwiperPagination(
            margin: const EdgeInsets.only(top: 0),

            builder: DotSwiperPaginationBuilder(
              activeColor: colors.primary,
              color: colors.secondary,
            ),
          ),

        itemCount: movies.length,

        // Primera forma de realizar:
        // itemBuilder: (context, idx) {
        //   final varMovie = movies[idx];
        //   return _CustomSlide(movie: varMovie,);
        // },

        // Segunda forma de realizar:
        // itemBuilder: (context, idx) {
        //   return _CustomSlide(movie: movies[idx]);
        // },

        // Tercera forma de realizar:
        itemBuilder: (context, idx) => _CustomSlide(movie: movies[idx])

      ),

    );
  }
}

class _CustomSlide extends StatelessWidget {

  final Movie movie;

  const _CustomSlide({
    required this.movie
  });

  @override
  Widget build(BuildContext context) {

    // con esto decoramos nuestro carrusel de imagenes
    final varDecoration = BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      boxShadow: const [

        BoxShadow(

          color: Colors.black45,
          blurRadius: 10,
          offset: Offset(0, 10),

        )

      ]
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: DecoratedBox(
        decoration: varDecoration,

        // "ClipRRect" nos permitira poner un border radius
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.network(
            movie.backdropPath,
            fit: BoxFit.cover,

            // con esto pondremos un color si la imagen aun no se cargo
            loadingBuilder: (context, child, loadingProgress) {
              if(loadingProgress != null) {
                return const DecoratedBox(
                  decoration: BoxDecoration(color: Colors.blue)
                );
              }
              return FadeIn(child: child);
            },
          ),
        ),
      
      ),

    );
  }
}


