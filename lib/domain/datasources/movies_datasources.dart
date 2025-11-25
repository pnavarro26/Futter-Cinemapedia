import 'package:cinemapedia/domain/entities/movie.dart';

abstract class MoviesDatasources {
  // definir como lucen los origenes de datos que puedne traer peliculas
  // definir los metodos que se ven a poder llamar para acceder a los origenes de datos

  Future<List<Movie>> getNowPlaying({int page = 1});

  Future<List<Movie>> getPopular({int page = 1});

  Future<List<Movie>> getUpcoming({int page = 1});

  Future<List<Movie>> getTopRated({int page = 1});

  Future<Movie> getMovieId(String id);

  Future<List<Movie>> searchMovie(String query);
}
