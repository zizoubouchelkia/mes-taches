import 'package:flutter/material.dart';

import '../models/livre.dart';
import '../widgets/liste_livres_par_statut.dart';

class TerminesPage extends StatelessWidget {
  const TerminesPage({
    super.key,
    required this.livres,
    required this.ouvrirFiche,
  });

  final List<Livre> livres;
  final Future<void> Function(Livre livre) ouvrirFiche;

  @override
  Widget build(BuildContext context) {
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
        title: const Text('Livres terminés'),
        backgroundColor: const Color(0xFF23344B),
        foregroundColor: Colors.white,
      ),
      body: ListeLivresParStatut(
        livres: livres,
        statut: 'Terminé',
        messageVide: 'Aucun livre terminé pour le moment.',
        ouvrirFiche: ouvrirFiche,
      ),
    );
  }
}