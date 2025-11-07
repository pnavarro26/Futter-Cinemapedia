// este Provider cambioa en base a otros Providers
// devuelve un valor boleano en base a si tenemos disponible la data o no

import 'package:cinemapedia/presentation/providers/movies/movies_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final initialLoadingProvider = Provider<bool>((ref) {
  final step1 = ref.watch(nowPlayingMoviesProvider).isEmpty;
  final step2 = ref.watch(popularMoviesProvider).isEmpty;
  final step3 = ref.watch(upcomingMoviesProvider).isEmpty;
  final step4 = ref.watch(topratedMoviesProvider).isEmpty;

  if (step1 || step2 || step3 || step4) return true;

  return false; // teminamos de cargar todas las peluculas => se obtuvo toda la info de todos los providers
});
