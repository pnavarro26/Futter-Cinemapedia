import 'package:cinemapedia/infrastructure/datasources/themoviedb_datasource.dart';
import 'package:cinemapedia/infrastructure/repositories/movie_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ----------------------------------------------------------------------------------------------------- //
// repositorio inmutable, es decir es de solo lectura, su objetivo es proporcionar a todos los demas     //
// providers la informacion necesaria para que puedan consultar la informacion de MoviesRepositoriesImpl //
// es decir, para que puean consultar todo lo que proporciona MoviesRepositoriesImpl                     //
// ----------------------------------------------------------------------------------------------------- //
final movieRepositoryProvider = Provider((ref) {
  return MoviesRepositoriesImpl(datasource: MovieDbDataSource());
});
