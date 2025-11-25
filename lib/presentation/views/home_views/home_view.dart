import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:cinemapedia/presentation/providers/movies/initial_loading_provider.dart';
import 'package:cinemapedia/presentation/providers/movies/movies_slideshow_provider.dart';
import 'package:cinemapedia/presentation/widgets/movies/movie_horizontal_listview.dart';
import 'package:cinemapedia/presentation/widgets/movies/movies_sliceshow.dart';
import 'package:cinemapedia/presentation/widgets/shared/custom_appbar.dart';
import '../../providers/movies/movies_providers.dart';
import '../../widgets/shared/full_screnn_loader.dart';

// cuanod este widger se cargue, queremos mandar a llamar la carga de la primera pagina //
class HomeView extends ConsumerStatefulWidget {
  const HomeView({super.key});

  @override
  HomeViewState createState() => HomeViewState(); // crea la instancia d ela clase _HomeViewState
}

class HomeViewState extends ConsumerState<HomeView> {
  @override
  void initState() {
    super.initState();

    // Obtiene la instancia del notifier que gestiona el estado de la lista de películas en reproducción actual.
    // Luego, se llama al método loadNextPage(), que se encarga de cargar la siguiente página de resultados de películas
    // Objetivo:
    //    - inicializar el widget, para que comiencen a cargar las películas sin requerir interacción del usuario.
    //    - acceder al notifier únicamente una vez, sin suscribirse a cambios. Esto es útil para inicializar valores
    //      de estados en el inicio del ciclo de vida del widget

    /*
    la diferencia está en que el ref.read se utiliza cuando solo necesitas acceder al valor del provider una vez y no quieres 
    que el widget se vuelva a reconstruir si ese valor cambia, por eso se usa en el initState que simplemente ejecutamos una 
    acción inicial, en cambio el ref.watch se usa dentro del build porque ahí sí necesitamos que el widget se actualice 
    automáticamente cada vez que el provider cambie, justo por eso Fernando cuando lo coloca menciona que ahí sí necesitamos 
    estar pendiente del estado, entonces en este caso primero leemos una vez para iniciar y luego observamos los cambios mientras 
    se renderiza el contenido.
    */
    ref.read(nowPlayingMoviesProvider.notifier).loaadNextPage();
    ref.read(popularMoviesProvider.notifier).loaadNextPage();
    ref.read(upcomingMoviesProvider.notifier).loaadNextPage();
    ref.read(topratedMoviesProvider.notifier).loaadNextPage();
  }

  @override
  Widget build(BuildContext context) {
    final initialLoading = ref.watch(initialLoadingProvider);

    // valida que los 4 Providers tengan un valor, para mostrar el CustomScrollView con las peliculas
    // en caso contrario, mustra el loader (FullScrennLoader)
    if (initialLoading) return FullScrennLoader();

    // esta pendiente de los cambios de estado (watch)
    final nowplayinfMovies = ref.watch(nowPlayingMoviesProvider);
    final popularMovies = ref.watch(popularMoviesProvider);
    final upcomingMovies = ref.watch(upcomingMoviesProvider);
    final toratedMovies = ref.watch(topratedMoviesProvider);

    // provider que esta pendiente de los cambios de la lista de peliculas
    // y solo regresa 6 peliculas
    final slideShowMovies = ref.watch(moviesSlideShowProvider);

    return CustomScrollView(
      // widget que trabaja con el scrollview
      slivers: [
        SliverAppBar(
          floating: true,
          flexibleSpace: FlexibleSpaceBar(title: CustomAppbar()),
        ),

        SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            return Column(
              children: [
                // widget CustomAppbar
                // CustomAppbar(),
                MoviesSliceshow(movies: slideShowMovies),

                MovieHorizontalListview(
                  movies: nowplayinfMovies,
                  title: 'En Cines',
                  subtitle: 'Lunes 20',
                  loadNextPage: () {
                    //print('Llamado del padre');
                    // read se usa dentri de funciones / callbacks
                    ref.read(nowPlayingMoviesProvider.notifier).loaadNextPage();
                  },
                ),

                MovieHorizontalListview(
                  movies: upcomingMovies,
                  title: 'Proximamente',
                  subtitle: 'Este mes',
                  loadNextPage: () {
                    //print('Llamado del padre');
                    // read se usa dentri de funciones / callbacks
                    ref.read(upcomingMoviesProvider.notifier).loaadNextPage();
                  },
                ),

                MovieHorizontalListview(
                  movies: popularMovies,
                  title: 'Populares',
                  //subtitle: 'Este mes',
                  loadNextPage: () {
                    //print('Llamado del padre');
                    // read se usa dentri de funciones / callbacks
                    ref.read(popularMoviesProvider.notifier).loaadNextPage();
                  },
                ),

                MovieHorizontalListview(
                  movies: toratedMovies,
                  title: 'Mejor Calificadas',
                  subtitle: 'Desde Siempre',
                  loadNextPage: () {
                    //print('Llamado del padre');
                    // read se usa dentri de funciones / callbacks
                    ref.read(topratedMoviesProvider.notifier).loaadNextPage();
                  },
                ),

                SizedBox(height: 50),
                // dado el padre, expande todo lo posible (tiene un lato y ancho fijo)
                /* Expanded(
            child: ListView.builder(
              itemCount: nowplayinfMovies.length,
              itemBuilder: (context, index) {
                final movie = nowplayinfMovies[index];
      
                return ListTile(title: Text(movie.title));
              },
            ),
          ),*/
              ],
            );
          }, childCount: 1),
        ),
      ],
    );
  }
}
