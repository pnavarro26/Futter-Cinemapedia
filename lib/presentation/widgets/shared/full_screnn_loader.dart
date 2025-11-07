import 'package:flutter/material.dart';

class FullScrennLoader extends StatelessWidget {
  final messages = <String>[
    'Cargando Peliculas',
    'Comprando Cotufas',
    'Cargando Populares',
    'Cargando Peliculas',
    'Esto esta tardando mas de lo esperado',
  ];

  Stream<String> getLoadingMessages() {
    // recorre el arreglo cada 1200 milesimas de segundo, y finaliza cuanod haya terminaod de recorre el arreglo (take)
    return Stream.periodic(const Duration(microseconds: 3000), (index) {
      //print(messages[index]);
      return messages[index];
    }).take(messages.length);
  }

  FullScrennLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Espere por favor'),
          const SizedBox(height: 10),
          const CircularProgressIndicator(strokeWidth: 2),
          const SizedBox(height: 10),

          StreamBuilder(
            stream: getLoadingMessages(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const Text('Cargando...');

              return Text(snapshot.data!);
            },
          ),
        ],
      ),
    );
  }
}
