import 'package:cinemapedia/domain/datasources/actors_datasource.dart';
import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:cinemapedia/domain/repositories/actors_repositories.dart';

class ActorsRepositoryImpl extends ActorsRepositories {
  // llama la definicion del Datasource y a sus metodos //
  final ActorsDatasources datasource;

  ActorsRepositoryImpl({required this.datasource});

  @override
  Future<List<Actor>> getActorsByMovie(movieId) {
    return datasource.getActorsByMovie(movieId);
  }
}
