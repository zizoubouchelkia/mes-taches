import 'package:flutter/material.dart';

import '../models/livre.dart';
import '../widgets/liste_livres_par_statut.dart';

class EnCoursPage extends StatelessWidget {
  const EnCoursPage({
    super.key,
    required this.livres,
    required this.ouvrirFiche,
  });

  final List<Livre> livres;
  final Future<void> Function(Livre livre) ouvrirFiche;

  @override
  Widget build(BuildContext context) {
    final nombre = livres
        .where(
          (livre) => livre.statut == 'En cours',
        )
        .length;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),
      appBar: AppBar(
        toolbarHeight: 66,
        leadingWidth: 82,
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
          ),
          child: const Text('Retour'),
        ),
        title: const Text(
          'Lectures en cours',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF203A5C),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(
              28,
              24,
              28,
              0,
            ),
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFFE3F2FD),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.auto_stories_rounded,
                    color: Color(0xFF1565C0),
                    size: 30,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Vos lectures actuelles',
                        style: TextStyle(
                          color: Color(0xFF1E3653),
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$nombre livre${nombre > 1 ? 's' : ''} en cours de lecture',
                        style: const TextStyle(
                          color: Color(0xFF746D64),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListeLivresParStatut(
              livres: livres,
              statut: 'En cours',
              messageVide:
                  'Aucune lecture en cours pour le moment.',
              ouvrirFiche: ouvrirFiche,
            ),
          ),
        ],
      ),
    );
  }
}