import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter_riverpod/legacy.dart';

final movieInfoProvider =
    StateNotifierProvider<MovieMapNotifier, Map<String, Movie>>((ref) {
      final fetchMovieDetail = ref.watch(movieRepositoryProvider).getMovieId;

      return MovieMapNotifier(getMovie: fetchMovieDetail);
    });

typedef GetMovieCallback = Future<Movie> Function(String movieId);

/*
<Map<String, Movie>
{
  '12345': Movie(),
  '12346': Movie(),
  '85417': Movie(),
  '54545': Movie(),
}
 */
class MovieMapNotifier extends StateNotifier<Map<String, Movie>> {
  final GetMovieCallback getMovie;

  MovieMapNotifier({required this.getMovie}) : super({});

  Future<void> loadMovie(String movieId) async {
    if (state[movieId] != null) return; // esta en cache
    print('realizando peticion htto');

    final movie = await getMovie(movieId);

    // genera un nuevo estado
    state = {...state, movieId: movie};
  }
}
