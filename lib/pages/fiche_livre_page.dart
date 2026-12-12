import 'package:flutter/material.dart';

import '../models/livre.dart';
import '../widgets/statut_livre.dart';
import 'formulaire_livre_page.dart';

class FicheLivrePage extends StatefulWidget {
  const FicheLivrePage({
    super.key,
    required this.livre,
    required this.onModification,
  });

  final Livre livre;
  final ValueChanged<Livre> onModification;

  @override
  State<FicheLivrePage> createState() => _FicheLivrePageState();
}

class _FicheLivrePageState extends State<FicheLivrePage> {
  late Livre _livre;

  @override
  void initState() {
    super.initState();
    _livre = widget.livre;
  }

  Future<void> _modifierLivre() async {
    final livreModifie = await Navigator.push<Livre>(
      context,
      MaterialPageRoute<Livre>(
        builder: (context) => FormulaireLivrePage(
          livreInitial: _livre,
        ),
      ),
    );

    if (!mounted || livreModifie == null) {
      return;
    }

    setState(() {
      _livre = livreModifie;
    });

    widget.onModification(livreModifie);
  }

  Future<void> _supprimerLivre() async {
    final confirmation = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Supprimer le livre'),
          content: Text(
            'Voulez-vous vraiment supprimer "${_livre.titre}" ?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Annuler'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              style: FilledButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );

    if (!mounted || confirmation != true) {
      return;
    }

    Navigator.pop<Livre>(context, _livre);
  }

  Widget _construireCouverture() {
    final imageUrl = _livre.imageUrl.trim();

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(
        maxWidth: 280,
        minHeight: 380,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: imageUrl.isNotEmpty
          ? Image.network(
              imageUrl,
              height: 380,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return _couvertureParDefaut();
              },
            )
          : _couvertureParDefaut(),
    );
  }

  Widget _couvertureParDefaut() {
    return Container(
      height: 380,
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF1F3552),
            Color(0xFF415E84),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.menu_book_rounded,
            size: 72,
            color: Colors.white,
          ),
          const SizedBox(height: 20),
          Text(
            _livre.titre,
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            _livre.auteur.isEmpty ? 'Auteur inconnu' : _livre.auteur,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFFE7EEF8),
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _badgeInfo({
    required IconData icon,
    required String texte,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: const Color(0xFFE4E0D7),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 18,
            color: const Color(0xFF1F3552),
          ),
          const SizedBox(width: 8),
          Text(
            texte,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Color(0xFF2B2B2B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _blocInfo({
    required IconData icon,
    required String titre,
    required String valeur,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x10000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFE9EEF5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF1F3552),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titre,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF6E6A63),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  valeur.isEmpty ? 'Non renseigné' : valeur,
                  style: const TextStyle(
                    fontSize: 17,
                    color: Color(0xFF2B2B2B),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F3EC),
      appBar: AppBar(
        leadingWidth: 84,
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
          ),
          child: const Text('Retour'),
        ),
        title: const Text('Fiche du livre'),
        backgroundColor: const Color(0xFF1F3552),
        foregroundColor: Colors.white,
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final grandEcran = constraints.maxWidth >= 800;

                final details = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _livre.titre,
                      style: const TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F3552),
                        height: 1.15,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      _livre.auteur.isEmpty
                          ? 'Auteur inconnu'
                          : _livre.auteur,
                      style: const TextStyle(
                        fontSize: 20,
                        color: Color(0xFF5F5B55),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        StatutLivre(statut: _livre.statut),
                        if (_livre.genre.isNotEmpty)
                          _badgeInfo(
                            icon: Icons.category_outlined,
                            texte: _livre.genre,
                          ),
                        if (_livre.annee.isNotEmpty)
                          _badgeInfo(
                            icon: Icons.calendar_month_outlined,
                            texte: _livre.annee,
                          ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x10000000),
                            blurRadius: 12,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Description',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1F3552),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _livre.description.isEmpty
                                ? 'Aucune description disponible pour ce livre.'
                                : _livre.description,
                            style: const TextStyle(
                              fontSize: 16,
                              height: 1.5,
                              color: Color(0xFF333333),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    _blocInfo(
                      icon: Icons.person_outline,
                      titre: 'Auteur',
                      valeur: _livre.auteur,
                    ),
                    const SizedBox(height: 14),
                    _blocInfo(
                      icon: Icons.category_outlined,
                      titre: 'Genre',
                      valeur: _livre.genre,
                    ),
                    const SizedBox(height: 14),
                    _blocInfo(
                      icon: Icons.calendar_today_outlined,
                      titre: 'Année de publication',
                      valeur: _livre.annee,
                    ),
                    const SizedBox(height: 14),
                    _blocInfo(
                      icon: Icons.bookmark_outline,
                      titre: 'Statut de lecture',
                      valeur: _livre.statut,
                    ),
                    const SizedBox(height: 26),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: FilledButton.icon(
                        onPressed: _modifierLivre,
                        icon: const Icon(Icons.edit),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF1F3552),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        label: const Text('Modifier le livre'),
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: OutlinedButton.icon(
                        onPressed: _supprimerLivre,
                        icon: const Icon(Icons.delete_outline),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red.shade700,
                          side: BorderSide(
                            color: Colors.red.shade300,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        label: const Text('Supprimer le livre'),
                      ),
                    ),
                  ],
                );

                if (grandEcran) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 280,
                        child: _construireCouverture(),
                      ),
                      const SizedBox(width: 28),
                      Expanded(child: details),
                    ],
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: SizedBox(
                        width: 280,
                        child: _construireCouverture(),
                      ),
                    ),
                    const SizedBox(height: 24),
                    details,
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}