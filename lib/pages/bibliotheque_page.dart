import 'package:flutter/material.dart';

import '../models/livre.dart';
import 'ajouter_livre_page.dart';

class BibliothequePage extends StatelessWidget {
  const BibliothequePage({super.key});

  static const List<Livre> livres = [
    Livre(
      titre: 'Le Petit Prince',
      auteur: 'Antoine de Saint-Exupéry',
      statut: 'En cours',
    ),
    Livre(
      titre: 'Le Fils du pauvre',
      auteur: 'Mouloud Feraoun',
      statut: 'À lire',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5EE),
      appBar: AppBar(
        title: const Text('Ma bibliothèque'),
        backgroundColor: const Color(0xFF23344B),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
        itemCount: livres.length,
        itemBuilder: (context, index) {
          final livre = livres[index];

          return Card(
            child: ListTile(
              leading: const Icon(Icons.menu_book),
              title: Text(livre.titre),
              subtitle: Text(livre.auteur),
              trailing: Text(livre.statut),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF23344B),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Ajouter un livre'),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AjouterLivrePage(),
            ),
          );
        },
      ),
    );
  }
}