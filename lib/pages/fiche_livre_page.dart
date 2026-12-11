import 'package:flutter/material.dart';

import '../models/livre.dart';

class FicheLivrePage extends StatelessWidget {
  const FicheLivrePage({super.key, required this.livre});

  final Livre livre;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5EE),
      appBar: AppBar(
        leadingWidth: 80,
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          style: TextButton.styleFrom(foregroundColor: Colors.white),
          child: const Text('Retour'),
        ),
        title: const Text('Fiche du livre'),
        backgroundColor: const Color(0xFF23344B),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                livre.titre,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      title: const Text('Auteur'),
                      subtitle: Text(livre.auteur),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      title: const Text('Statut de lecture'),
                      subtitle: Text(livre.statut),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}