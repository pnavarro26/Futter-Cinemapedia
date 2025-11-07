import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter_riverpod/legacy.dart';

// ----------------------------------------------------------------------
// consultar las peliculas que estan AHORA en el cina
// StateNotifierProvider = proveedor de informacion que notifica cuanod cambia el estado
// ----------------------------------------------------------------------
final nowPlayingMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
      final fetchMoreMovies = ref.watch(movieRepositoryProvider).getNowPlaying;

      return MoviesNotifier(fetchMoreMovies: fetchMoreMovies);
    });

final popularMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
      final fetchMoreMovies = ref.watch(movieRepositoryProvider).getPopular;

      return MoviesNotifier(fetchMoreMovies: fetchMoreMovies);
    });

final upcomingMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
      final fetchMoreMovies = ref.watch(movieRepositoryProvider).getUpcoming;

      return MoviesNotifier(fetchMoreMovies: fetchMoreMovies);
    });

final topratedMoviesProvider =
    StateNotifierProvider<MoviesNotifier, List<Movie>>((ref) {
      final fetchMoreMovies = ref.watch(movieRepositoryProvider).getTopRated;

      return MoviesNotifier(fetchMoreMovies: fetchMoreMovies);
    });

// ----------------------------------------------------------------------
// definir el caso de uso para traer las peliculas
// el MoviesNotifier para cargar las siguienets peliculas(nuevo page), va a recibir esa funcion
// ----------------------------------------------------------------------
typedef MovieCallback = Future<List<Movie>> Function({int page});

// ----------------------------------------------------------------------
// StateNotifier: clase que sirve para manejar el estado (List<Movie>)
// ----------------------------------------------------------------------
class MoviesNotifier extends StateNotifier<List<Movie>> {
  int currentPage = 0;
  bool isLoading = false;
  MovieCallback fetchMoreMovies;

  // estado inicial
  MoviesNotifier({required this.fetchMoreMovies}) : super([]);

  Future<void> loaadNextPage() async {
    if (isLoading) return;

    isLoading = true;
    //print('loading more movies');
    currentPage++;
    final List<Movie> movies = await fetchMoreMovies(page: currentPage);
    state = [...state, ...movies];
    await Future.delayed(const Duration(milliseconds: 300));
    isLoading = false;
  }
}
