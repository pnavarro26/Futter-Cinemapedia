import 'package:cinemapedia/domain/entities/movie.dart';

abstract class MoviesRepositories {
  // son los encargados de llamar al DataSource correspondiente, ya que el repositorio,
  // es el encargado de llamar al datasource que corresponda en caso de que se tengan varios
  // datasource

  Future<List<Movie>> getNowPlaying({int page = 1});

  Future<List<Movie>> getPopular({int page = 1});

  Future<List<Movie>> getUpcoming({int page = 1});

  Future<List<Movie>> getTopRated({int page = 1});

  Future<Movie> getMovieId(String id);

  Future<List<Movie>> searchMovie(String query);
}
