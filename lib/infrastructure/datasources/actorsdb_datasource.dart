import 'package:cinemapedia/config/constans/environmet.dart';
import 'package:cinemapedia/domain/datasources/actors_datasource.dart';
import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:cinemapedia/infrastructure/mappers/actor_mapper.dart';
import 'package:cinemapedia/infrastructure/models/credits_response.dart';
import 'package:dio/dio.dart';

// implementar el metodo MovieDbDataSource que extiende del Datasource del DOMAIN(MoviesDatasources)
class ActorsMovieDbDatasource extends ActorsDatasources {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      queryParameters: {
        'api_key': Environment.themovieDbKey,
        'language': 'es-VE',
      },
    ),
  );

  @override
  Future<List<Actor>> getActorsByMovie(movieId) async {
    final response = await dio.get('/movie/$movieId/credits');
    final creditsResponse = CreditsResponse.fromJson(response.data);

    final List<Actor> actors = creditsResponse.cast
        .map((e) => ActorMapper.castToEntity(e))
        .toList();

    return actors;
  }
}
