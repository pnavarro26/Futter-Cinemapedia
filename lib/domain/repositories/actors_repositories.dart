import 'package:cinemapedia/domain/entities/actor.dart';

abstract class ActorsRepositories {
  // son los encargados de llamar al DataSource correspondiente, ya que el repositorio,
  // es el encargado de llamar al datasource que corresponda en caso de que se tengan varios
  // datasource

  Future<List<Actor>> getActorsByMovie(movieId);
}
