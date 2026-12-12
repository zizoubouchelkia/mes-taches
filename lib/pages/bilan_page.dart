import 'package:flutter/material.dart';

import '../models/livre.dart';

class BilanPage extends StatelessWidget {
  const BilanPage({
    super.key,
    required this.livres,
  });

  final List<Livre> livres;

  Widget _carteStatistique({
    required String titre,
    required String sousTitre,
    required int nombre,
    required IconData icone,
    required Color couleur,
  }) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFFE5E0D8),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: couleur.withOpacity(0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              icone,
              color: couleur,
              size: 30,
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  titre,
                  style: const TextStyle(
                    color: Color(0xFF1E3653),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  sousTitre,
                  style: const TextStyle(
                    color: Color(0xFF777169),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '$nombre',
            style: TextStyle(
              color: couleur,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = livres.length;

    final aLire = livres
        .where(
          (livre) => livre.statut == 'À lire',
        )
        .length;

    final enCours = livres
        .where(
          (livre) => livre.statut == 'En cours',
        )
        .length;

    final termines = livres
        .where(
          (livre) => livre.statut == 'Terminé',
        )
        .length;

    final progression = total == 0
        ? 0.0
        : termines / total;

    final pourcentage =
        (progression * 100).round();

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
          'Bilan de lecture',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF203A5C),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 900,
          ),
          child: ListView(
            padding: const EdgeInsets.all(28),
            children: [
              Container(
                padding: const EdgeInsets.all(26),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF203A5C),
                      Color(0xFF315D89),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Votre progression',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Suivez l’évolution de vos lectures.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Text(
                          '$pourcentage%',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 18),
                        Expanded(
                          child: ClipRRect(
                            borderRadius:
                                BorderRadius.circular(20),
                            child:
                                LinearProgressIndicator(
                              value: progression,
                              minHeight: 12,
                              backgroundColor:
                                  Colors.white24,
                              color: const Color(
                                0xFF80C783,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              _carteStatistique(
                titre: 'Total',
                sousTitre:
                    'Tous les livres de votre bibliothèque',
                nombre: total,
                icone:
                    Icons.library_books_outlined,
                couleur:
                    const Color(0xFF203A5C),
              ),
              const SizedBox(height: 14),
              _carteStatistique(
                titre: 'À lire',
                sousTitre:
                    'Livres que vous souhaitez découvrir',
                nombre: aLire,
                icone:
                    Icons.bookmark_border_rounded,
                couleur:
                    const Color(0xFFEF6C00),
              ),
              const SizedBox(height: 14),
              _carteStatistique(
                titre: 'En cours',
                sousTitre:
                    'Lectures actuellement commencées',
                nombre: enCours,
                icone:
                    Icons.auto_stories_rounded,
                couleur:
                    const Color(0xFF1565C0),
              ),
              const SizedBox(height: 14),
              _carteStatistique(
                titre: 'Terminés',
                sousTitre:
                    'Livres que vous avez terminés',
                nombre: termines,
                icone:
                    Icons.check_circle_outline_rounded,
                couleur:
                    const Color(0xFF2E7D32),
              ),
            ],
          ),
        ),
      ),
    );
  }
}