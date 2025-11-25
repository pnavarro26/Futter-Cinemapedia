import 'package:cinemapedia/domain/entities/actor.dart';
import 'package:cinemapedia/presentation/providers/actors/actors_repository_provider.dart';
import 'package:flutter_riverpod/legacy.dart';

// ----------------------------------------------------------------------
// consultar las peliculas que estan AHORA en el cina
// StateNotifierProvider = proveedor de informacion que notifica cuanod cambia el estado
// ----------------------------------------------------------------------
final actorsByMoviesProvider =
    StateNotifierProvider<ActorsNotifier, Map<String, List<Actor>>>((ref) {
      final fetchActors = ref.watch(actorRepositoryProvider).getActorsByMovie;

      return ActorsNotifier(fetchActors: fetchActors);
    });

// ----------------------------------------------------------------------
// definir el caso de uso para traer las peliculas
// el MoviesNotifier para cargar las siguienets peliculas(nuevo page), va a recibir esa funcion
// ----------------------------------------------------------------------
typedef ActorCallback = Future<List<Actor>> Function(String movieId);

// ----------------------------------------------------------------------
// StateNotifier: clase que sirve para manejar el estado (List<Movie>)
// ----------------------------------------------------------------------
class ActorsNotifier extends StateNotifier<Map<String, List<Actor>>> {
  bool isLoading = false;
  ActorCallback fetchActors;

  // estado inicial
  ActorsNotifier({required this.fetchActors}) : super({});

  Future<void> loadActors(String movieId) async {
    if (isLoading) return;

    isLoading = true;
    //print('loading more actors');
    // si esta en chache, no busco nuevamente los actores

    /*
    El state en este caso funciona como una especie de caché al almacenar la información que ya ha sido cargada, para evitar tener que cargarla nuevamente.
    Cuando llamas a loadActors, primero verifica si el Actor ya está en el state. Si es así, simplemente retorna y no hace nada más. 
    Si el Actor no está en el state, entonces llama a fetchActors para obtener el Actor, y luego actualiza el state para incluir el nuevo Actor.

    De esta manera, la próxima vez que llames a loadActors con el mismo movieId, no necesitará llamar a fetchActors nuevamente, ya que el Actor ya estará en el state. 
    De esta manera se almacenan los resultados de las operaciones más costosas para que podamos reutilizarlos más tarde sin tener que repetir la operación.
    */

    if (state[movieId] != null) return;

    final List<Actor> actors = await fetchActors(movieId);

    state = {...state, movieId: actors};
    await Future.delayed(const Duration(milliseconds: 300));
    isLoading = false;
  }
}
