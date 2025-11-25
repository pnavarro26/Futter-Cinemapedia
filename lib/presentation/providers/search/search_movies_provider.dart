import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final serachQueryProvider = StateProvider<String>((ref) => '');

final searchMoviesProvider =
    StateNotifierProvider<SearchmoviesNotifier, List<Movie>>((ref) {
      final movieRepository = ref.read(movieRepositoryProvider);

      return SearchmoviesNotifier(
        searchMoviesCallback: movieRepository.searchMovie,
        ref: ref,
      );
    });

typedef SearchMoviesCallback = Future<List<Movie>> Function(String query);

class SearchmoviesNotifier extends StateNotifier<List<Movie>> {
  final SearchMoviesCallback searchMoviesCallback;
  final Ref ref;

  SearchmoviesNotifier({required this.ref, required this.searchMoviesCallback})
    : super([]);

  Future<List<Movie>> searchMoviesByQuery(String query) async {
    final List<Movie> movies = await searchMoviesCallback(query);

    ref.read(serachQueryProvider.notifier).update((state) => query);

    state =
        movies; // no se hace el spred (...) porque no quiero mantener las peliculas anteriones, solo quiero mantenet en el estado, el nuevo listado de peliculas de la busqueda

    return movies;
  }
}
