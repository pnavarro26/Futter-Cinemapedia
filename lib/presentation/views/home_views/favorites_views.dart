import 'package:flutter/material.dart';

class FavoritiesView extends StatelessWidget {
  const FavoritiesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorities')),
      body: const Center(child: Text('Favorities View')),
    );
  }
}
