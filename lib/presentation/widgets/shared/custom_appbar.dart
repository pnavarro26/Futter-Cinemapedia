import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/delegates/search_movie_deledate.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../providers/providers.dart';

class CustomAppbar extends ConsumerWidget {
  const CustomAppbar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final titleStyle = Theme.of(context).textTheme.titleMedium;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: SizedBox(
          width: double.infinity, // dale todo el ancho que se pueda
          child: Row(
            children: [
              // icono de peliculas
              Icon(Icons.movie_outlined, color: colors.primary),
              const SizedBox(width: 5),
              // descripcion
              Text('Cinemapedia', style: titleStyle),

              const Spacer(), // toma todo el espacio disponible
              // Bonton de busqueda
              IconButton(
                onPressed: () {
                  final searchmovies = ref.read(searchMoviesProvider);

                  //final movieRepository = ref.read(movieRepositoryProvider);
                  final searchQuery = ref.read(serachQueryProvider);

                  //final movie =
                  showSearch<Movie?>(
                    query: searchQuery,
                    context: context,
                    // delegate, es el encargado de trabajar la busqueda
                    delegate: SearchMovieDeledate(
                      // funcion para hacer la busqueda de peliculas
                      searchMovies: ref
                          .read(searchMoviesProvider.notifier)
                          .searchMoviesByQuery,
                      initialMovies: [],
                      // searchMovies: (query) {
                      //   ref
                      //       .read(serachQueryProvider.notifier)
                      //       .update((state) => query);

                      //   return movieRepository.searchMovie(query);
                      // },
                    ),
                  ).then((movie) {
                    if (movie == null) return;
                    if (context.mounted) {
                      context.push('/movie/${movie.id}');
                    }
                  });
                },
                icon: Icon(Icons.search),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
