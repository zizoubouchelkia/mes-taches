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
  State<FicheLivrePage> createState() =>
      _FicheLivrePageState();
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

  Widget _couvertureParDefaut() {
    return Container(
      height: 260,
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
      padding: const EdgeInsets.all(18),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.auto_stories_rounded,
            size: 54,
            color: Colors.white,
          ),
          const SizedBox(height: 14),
          Text(
            _livre.titre,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _livre.auteur,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _couverture() {
    if (_livre.imageUrl.trim().isEmpty) {
      return _couvertureParDefaut();
    }

    return Image.network(
      _livre.imageUrl,
      height: 260,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) =>
          _couvertureParDefaut(),
    );
  }

  Widget _infoCompacte({
    required IconData icon,
    required String titre,
    required String valeur,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE5E0D8),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF0F6),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              size: 20,
              color: const Color(0xFF203A5C),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titre,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF777169),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  valeur.isEmpty ? 'Non renseigné' : valeur,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF222222),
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
    final largeur = MediaQuery.of(context).size.width;
    final desktop = largeur >= 780;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F4EE),
      appBar: AppBar(
        toolbarHeight: 66,
        backgroundColor: const Color(0xFF203A5C),
        foregroundColor: Colors.white,
        leadingWidth: 82,
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
          ),
          child: const Text('Retour'),
        ),
        title: const Text(
          'Fiche du livre',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 1050,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: desktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 220,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: _couverture(),
                        ),
                      ),
                      const SizedBox(width: 26),
                      Expanded(
                        child: _details(),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      SizedBox(
                        width: 210,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: _couverture(),
                        ),
                      ),
                      const SizedBox(height: 22),
                      _details(),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  Widget _details() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _livre.titre,
          style: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Color(0xFF203A5C),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          _livre.auteur,
          style: const TextStyle(
            fontSize: 18,
            color: Color(0xFF6D6860),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            StatutLivre(
              statut: _livre.statut,
            ),
            if (_livre.genre.isNotEmpty)
              Chip(
                avatar: const Icon(
                  Icons.category_outlined,
                  size: 16,
                ),
                label: Text(_livre.genre),
              ),
            if (_livre.annee.isNotEmpty)
              Chip(
                avatar: const Icon(
                  Icons.calendar_month_outlined,
                  size: 16,
                ),
                label: Text(_livre.annee),
              ),
          ],
        ),
        const SizedBox(height: 18),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: const Color(0xFFE5E0D8),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Description',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF203A5C),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _livre.description.isEmpty
                    ? 'Aucune description disponible.'
                    : _livre.description,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.45,
                  color: Color(0xFF333333),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _infoCompacte(
          icon: Icons.person_outline,
          titre: 'Auteur',
          valeur: _livre.auteur,
        ),
        const SizedBox(height: 10),
        _infoCompacte(
          icon: Icons.category_outlined,
          titre: 'Genre',
          valeur: _livre.genre,
        ),
        const SizedBox(height: 10),
        _infoCompacte(
          icon: Icons.calendar_today_outlined,
          titre: 'Année de publication',
          valeur: _livre.annee,
        ),
        const SizedBox(height: 10),
        _infoCompacte(
          icon: Icons.bookmark_outline,
          titre: 'Statut de lecture',
          valeur: _livre.statut,
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 48,
                child: FilledButton.icon(
                  onPressed: _modifierLivre,
                  icon: const Icon(Icons.edit),
                  style: FilledButton.styleFrom(
                    backgroundColor:
                        const Color(0xFF203A5C),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  label: const Text('Modifier'),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SizedBox(
                height: 48,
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
                  label: const Text('Supprimer'),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}