import 'package:cinemapedia/domain/entities/movie.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final moviesSlideShowProvider = Provider<List<Movie>>((ref) {
  final nowplayinfMovies = ref.watch(nowPlayingMoviesProvider);

  if (nowplayinfMovies.isEmpty) {
    return [];
  }

  return nowplayinfMovies.sublist(0, 6);
});
