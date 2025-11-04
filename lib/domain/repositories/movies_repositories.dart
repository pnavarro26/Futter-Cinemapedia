import 'package:cinemapedia/domain/entities/movie.dart';

abstract class MoviesRepositories {
  // definir como lucen los origenes de datos que puedne traer peliculas
  // definir los metodos que se ven a poder llamar para acceder a los origenes de datos

  Future<List<Movie>> getNowPlaying({int page = 1});
}
