import 'package:flutter/material.dart';
import '../models/livre.dart';

class BilanPage extends StatelessWidget {
  const BilanPage({
    super.key,
    required this.livres,
  });

  final List<Livre> livres;

  Widget _carte(
    String titre,
    int nombre,
    IconData icone,
    Color couleur,
  ) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Icon(icone, color: couleur, size: 32),
        title: Text(titre),
        trailing: Text(
          '$nombre',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: couleur,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = livres.length;

    final aLire = livres
        .where((livre) => livre.statut == 'À lire')
        .length;

    final enCours = livres
        .where((livre) => livre.statut == 'En cours')
        .length;

    final termines = total - aLire - enCours;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5EE),
      appBar: AppBar(
        leadingWidth: 80,
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
          ),
          child: const Text('Retour'),
        ),
        title: const Text('Bilan de lecture'),
        backgroundColor: const Color(0xFF23344B),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _carte(
            'Nombre total de livres',
            total,
            Icons.library_books,
            const Color(0xFF23344B),
          ),
          _carte(
            'À lire',
            aLire,
            Icons.bookmark,
            Colors.orange,
          ),
          _carte(
            'En cours',
            enCours,
            Icons.menu_book,
            Colors.blue,
          ),
          _carte(
            'Terminés',
            termines,
            Icons.check_circle,
            Colors.green,
          ),
        ],
      ),
    );
  }
}