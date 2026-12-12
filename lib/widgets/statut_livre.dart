import 'package:flutter/material.dart';

class StatutLivre extends StatelessWidget {
  const StatutLivre({
    super.key,
    required this.statut,
  });

  final String statut;

  @override
  Widget build(BuildContext context) {
    Color couleur;
    Color fond;

    switch (statut) {
      case 'À lire':
        couleur = const Color(0xFFE65100);
        fond = const Color(0xFFFFF3E0);
        break;

      case 'En cours':
        couleur = const Color(0xFF1565C0);
        fond = const Color(0xFFE3F2FD);
        break;

      case 'Terminé':
        couleur = const Color(0xFF2E7D32);
        fond = const Color(0xFFE8F5E9);
        break;

      default:
        couleur = Colors.grey;
        fond = Colors.grey.shade200;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: fond,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        statut,
        style: TextStyle(
          color: couleur,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}