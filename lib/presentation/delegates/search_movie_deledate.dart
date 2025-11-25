import 'package:flutter/material.dart';
import 'dart:async';

import 'package:animate_do/animate_do.dart';
import 'package:cinemapedia/config/helpers/human_formats.dart';
import 'package:cinemapedia/domain/entities/movie.dart';

// defino una funcion que cumpla la firma (lo que estoy esperando)
// en ese caso, una funcion que recibe un String (query) y devuelve una lista de Movie
// esta es la funcion que voy a mandar a llamar para traer las peliculas
typedef SearchMovieCallback = Future<List<Movie>> Function(String query);

class SearchMovieDeledate extends SearchDelegate<Movie?> {
  // funcion que voy a mandar a llamar para traer las peliculas
  final SearchMovieCallback searchMovies;

  List<Movie> initialMovies;

  // el debouncer regresa el listado de peliculas asociado al string
  // StreamController.broadcast() => permite tener multiples listener,
  // varios widget escuchando esta peticion
  StreamController<List<Movie>> debounceMovies = StreamController.broadcast();

  StreamController<bool> isLoadingStream = StreamController.broadcast();

  // emitir un valor cuando la persona deja de escribir por x periodo de tiempo //
  Timer? _debouncerTimer;

  SearchMovieDeledate({
    required this.initialMovies,
    required this.searchMovies,
  });

  void clearStreams() {
    debounceMovies.close();
  }

  // metodo encargado de emitir los resultados de busqueda de peliculas //
  // cuando el query cambia, emite un nuevo resultado de peliculas//
  void onQueryChage(String query) {
    //print('query cambio');

    // cada vez que el query cambia, coloco el isLoading en true (icono girando) //
    isLoadingStream.add(true);

    // si _debouncerTimer tiene valos y esta activo, entonces voy a limpiarlo
    // si esta activo lo cancela
    // solo se dispara si la persona deja de escribir y espéra milliseconds: 500 para llamar ala peticion
    if (_debouncerTimer?.isActive ?? false) _debouncerTimer!.cancel();

    _debouncerTimer = Timer(const Duration(milliseconds: 500), () async {
      // peticion http
      // buscar peliculas y Emitir al stream
      //print('buscando peliculas');

      // buscar peliculas y emitir al stream
      // coloco esto en este punto, para cnservar los resultados de la busqueda anterior
      if (query.isEmpty) {
        debounceMovies.add([]);
        return;
      }

      final movies = await searchMovies(query);
      debounceMovies.add(movies);
      initialMovies = movies;
      isLoadingStream.add(false);
    });
  }

  @override
  String get searchFieldLabel => 'Buscar película';

  Widget buildResultsAndSuggestionsCommon(BuildContext context) {
    return StreamBuilder(
      initialData: initialMovies,
      stream: debounceMovies.stream,
      builder: (context, snapshot) {
        final movies = snapshot.data ?? [];

        return ListView.builder(
          itemCount: movies.length,
          itemBuilder: (context, index) {
            final movie = movies[index];
            return _MovieSearchItem(
              movie: movie,
              onMovieSelected: (contex, movie) {
                clearStreams();
                close(context, movie);
              },
            );
          },
        );
      },
    );
  }

  // buildActions: construir las acciones
  // las acciones que se ejecutan mientras el usuario escribe la pelicula que quiere bscar
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      StreamBuilder(
        initialData: false,
        stream: isLoadingStream.stream,
        builder: (context, snapshot) {
          final isLoading = snapshot.data ?? false;

          return isLoading
              ? SpinPerfect(
                  duration: const Duration(seconds: 20),
                  spins: 10,
                  child: IconButton(
                    // borra la caja de texto('Buscar película')
                    onPressed: () => query = '',
                    icon: Icon(Icons.refresh_rounded),
                  ),
                )
              : FadeIn(
                  animate: query
                      .isNotEmpty, // lo mismo que la condicion dle If(query.isNotEmpty)
                  child: IconButton(
                    // borra la caja de texto('Buscar película')
                    onPressed: () => query = '',
                    icon: Icon(Icons.clear),
                  ),
                );
        },
      ),

      // if (query.isNotEmpty)
      // SpinPerfect(
      //   duration: const Duration(seconds: 20),
      //   spins: 10,
      //   child: IconButton(
      //     // borra la caja de texto('Buscar película')
      //     onPressed: () => query = '',
      //     icon: Icon(Icons.refresh_rounded),
      //   ),
      // ),

      // FadeIn(
      //   animate: query
      //       .isNotEmpty, // lo mismo que la condicion dle If(query.isNotEmpty)
      //   child: IconButton(
      //     // borra la caja de texto('Buscar película')
      //     onPressed: () => query = '',
      //     icon: Icon(Icons.clear),
      //   ),
      // )
    ];
  }

  // buildLeading: construir un icono (al inicio del appbar)
  // salir de la busqueda
  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        clearStreams();
        close(context, null);
      },
      icon: Icon(Icons.arrow_back_ios_new_rounded),
    );
  }

  // buildLeading: resukltados que se muestran cuanod se presiona enter
  @override
  Widget buildResults(BuildContext context) {
    return buildResultsAndSuggestionsCommon(context);
    // return StreamBuilder(
    //   initialData: initialMovies,
    //   stream: debounceMovies.stream,
    //   builder: (context, snapshot) {
    //     final movies = snapshot.data ?? [];

    //     return ListView.builder(
    //       itemCount: movies.length,
    //       itemBuilder: (context, index) {
    //         final movie = movies[index];
    //         return _MovieSearchItem(
    //           movie: movie,
    //           onMovieSelected: (contex, movie) {
    //             clearStreams();
    //             close(context, movie);
    //           },
    //         );
    //         //return ListTile(title: Text(movie.title));
    //       },
    //     );
    //   },
    // );
  }

  // buildLeading: cuanod la persona esta escribiendo
  // se dispara cuanod la persona esta escribienod algo
  @override
  Widget buildSuggestions(BuildContext context) {
    // siempre que se toque una tecla va a estar entrando a esta funcion
    onQueryChage(query);
    return buildResultsAndSuggestionsCommon(context);
    // return StreamBuilder(
    //   initialData: initialMovies,
    //   stream: debounceMovies.stream,
    //   // future: searchMovies(
    //   //   query,
    //   // ), // aqui se ejecuta la funcion para buscra las peliculas pasada por referencia/parametro a la clase
    //   builder: (context, snapshot) {
    //     // print('realizando peticion');

    //     final movies = snapshot.data ?? [];

    //     return ListView.builder(
    //       itemCount: movies.length,
    //       itemBuilder: (context, index) {
    //         final movie = movies[index];
    //         return _MovieSearchItem(
    //           movie: movie,
    //           onMovieSelected: (contex, movie) {
    //             clearStreams();
    //             close(context, movie);
    //           },
    //         );
    //         //return ListTile(title: Text(movie.title));
    //       },
    //     );
    //   },
    // );
  }
}

class _MovieSearchItem extends StatelessWidget {
  final Movie movie;
  final Function onMovieSelected;

  const _MovieSearchItem({required this.movie, required this.onMovieSelected});

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme;

    final size = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: () {
        onMovieSelected(context, movie);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Row(
          children: [
            // image
            SizedBox(
              width: size.width * 0.2,

              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  movie.posterPath,
                  loadingBuilder: (context, child, loadingProgress) =>
                      FadeIn(child: child),
                ),
              ),
            ),
            SizedBox(width: 5),
            SizedBox(
              width: size.width * 0.7,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(movie.title, style: textStyle.titleMedium),

                  (movie.overview.length > 100)
                      ? Text('${movie.overview.substring(0, 100)}...')
                      : Text(movie.overview),

                  Row(
                    children: [
                      Icon(
                        Icons.star_half_outlined,
                        color: Colors.yellow.shade800,
                      ),
                      SizedBox(width: 5),
                      Text(
                        HumanFormats.number(movie.voteAverage, 1),
                        style: textStyle.bodyMedium!.copyWith(
                          color: Colors.yellow.shade900,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            //descripcion
          ],
        ),
      ),
    );
  }
}
