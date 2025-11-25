import 'package:cinemapedia/domain/entities/actor.dart';

abstract class ActorsDatasources {
  // definir como lucen los origenes de datos que puedne traer peliculas
  // definir los metodos que se ven a poder llamar para acceder a los origenes de datos

  Future<List<Actor>> getActorsByMovie(movieId);
}
