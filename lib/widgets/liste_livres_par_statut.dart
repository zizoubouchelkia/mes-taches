import 'package:flutter/material.dart';

import '../models/livre.dart';
import 'statut_livre.dart';

class ListeLivresParStatut extends StatelessWidget {
  const ListeLivresParStatut({
    super.key,
    required this.livres,
    required this.statut,
    required this.messageVide,
    required this.ouvrirFiche,
  });

  final List<Livre> livres;
  final String statut;
  final String messageVide;
  final Future<void> Function(Livre livre) ouvrirFiche;

  Color _couleurStatut() {
    switch (statut) {
      case 'À lire':
        return const Color(0xFFEF6C00);

      case 'En cours':
        return const Color(0xFF1565C0);

      case 'Terminé':
        return const Color(0xFF2E7D32);

      default:
        return const Color(0xFF203A5C);
    }
  }

  IconData _iconeStatut() {
    switch (statut) {
      case 'À lire':
        return Icons.bookmark_border_rounded;

      case 'En cours':
        return Icons.auto_stories_rounded;

      case 'Terminé':
        return Icons.check_circle_outline_rounded;

      default:
        return Icons.library_books_outlined;
    }
  }

  Widget _couverture(Livre livre) {
    if (livre.imageUrl.trim().isNotEmpty) {
      return Image.network(
        livre.imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) =>
            _couvertureParDefaut(livre),
      );
    }

    return _couvertureParDefaut(livre);
  }

  Widget _couvertureParDefaut(Livre livre) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF294D76),
            Color(0xFF3D638F),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.auto_stories_rounded,
                color: Colors.white,
                size: 34,
              ),
              const SizedBox(height: 10),
              Text(
                livre.titre,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _carteLivre(Livre livre) {
    return InkWell(
      onTap: () => ouvrirFiche(livre),
      borderRadius: BorderRadius.circular(18),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: const Color(0xFFE5E0D8),
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x10000000),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _couverture(livre),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                12,
                10,
                12,
                12,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    livre.titre,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF1E3653),
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    livre.auteur,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF777169),
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 8),
                  StatutLivre(
                    statut: livre.statut,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final livresFiltres = livres
        .where((livre) => livre.statut == statut)
        .toList();

    if (livresFiltres.isEmpty) {
      return Center(
        child: Container(
          margin: const EdgeInsets.all(24),
          padding: const EdgeInsets.all(32),
          constraints: const BoxConstraints(
            maxWidth: 500,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: const Color(0xFFE5E0D8),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: _couleurStatut().withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  _iconeStatut(),
                  color: _couleurStatut(),
                  size: 34,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                messageVide,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 17,
                  color: Color(0xFF6F6A63),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        return GridView.builder(
          padding: const EdgeInsets.all(28),
          gridDelegate:
              const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 270,
            mainAxisSpacing: 18,
            crossAxisSpacing: 18,
            childAspectRatio: 0.78,
          ),
          itemCount: livresFiltres.length,
          itemBuilder: (context, index) {
            return _carteLivre(
              livresFiltres[index],
            );
          },
        );
      },
    );
  }
}