import 'package:flutter/material.dart';

import '../models/livre.dart';
import 'a_lire_page.dart';
import 'en_cours_page.dart';
import 'fiche_livre_page.dart';
import 'formulaire_livre_page.dart';
import 'bilan_page.dart';
import 'termines_page.dart';

class BibliothequePage extends StatefulWidget {
  const BibliothequePage({super.key});

  @override
  State<BibliothequePage> createState() =>
      _BibliothequePageState();
}

class _BibliothequePageState
    extends State<BibliothequePage> {
  final List<Livre> _livres = [
    const Livre(
      titre: 'Le Petit Prince',
      auteur: 'Antoine de Saint-Exupéry',
      statut: 'En cours',
    ),
    const Livre(
      titre: 'Le Fils du pauvre',
      auteur: 'Mouloud Feraoun',
      statut: 'À lire',
    ),
  ];

  Future<void> _ouvrirFormulaire() async {
    final nouveauLivre = await Navigator.push<Livre>(
      context,
      MaterialPageRoute<Livre>(
        builder: (context) =>
            const FormulaireLivrePage(),
      ),
    );

    if (!mounted || nouveauLivre == null) {
      return;
    }

    setState(() {
      _livres.add(nouveauLivre);
    });
  }

  Future<void> _ouvrirFiche(Livre livre) async {
    final index = _livres.indexOf(livre);

    if (index == -1) {
      return;
    }

    final livreASupprimer = await Navigator.push<Livre>(
      context,
      MaterialPageRoute<Livre>(
        builder: (context) => FicheLivrePage(
          livre: livre,
          onModification: (livreModifie) {
            setState(() {
              _livres[index] = livreModifie;
            });
          },
        ),
      ),
    );

    if (!mounted || livreASupprimer == null) {
      return;
    }

    setState(() {
      _livres.remove(livreASupprimer);
    });
  }

  void _ouvrirPage(Widget page) {
    Navigator.push<void>(
      context,
      MaterialPageRoute<void>(
        builder: (context) => page,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5EE),
      appBar: AppBar(
        title: const Text('Ma bibliothèque'),
        backgroundColor: const Color(0xFF23344B),
        foregroundColor: Colors.white,
        actions: [
          TextButton(
            onPressed: () => _ouvrirPage(
              ALirePage(
                livres: _livres,
                ouvrirFiche: _ouvrirFiche,
              ),
            ),
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
            ),
            child: const Text('À lire'),
          ),
          TextButton(
            onPressed: () => _ouvrirPage(
              EnCoursPage(
                livres: _livres,
                ouvrirFiche: _ouvrirFiche,
              ),
            ),
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
            ),
            child: const Text('En cours'),
          ),
          TextButton(
            onPressed: () => _ouvrirPage(
              TerminesPage(
                livres: _livres,
                ouvrirFiche: _ouvrirFiche,
              ),
            ),
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
            ),
            child: const Text('Terminés'),
          ),
          TextButton(
            onPressed: () => _ouvrirPage(
              BilanPage(livres: _livres),
            ),
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
            ),
            child: const Text('Bilan'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(
          16, 16, 16, 88,
        ),
        itemCount: _livres.length,
        itemBuilder: (context, index) {
          final livre = _livres[index];

          return Card(
            child: ListTile(
              leading: const Icon(Icons.menu_book),
              title: Text(livre.titre),
              subtitle: Text(livre.auteur),
              trailing: Text(livre.statut),
              onTap: () => _ouvrirFiche(livre),
            ),
          );
        },
      ),
      floatingActionButton:
          FloatingActionButton.extended(
        backgroundColor: const Color(0xFF23344B),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Ajouter un livre'),
        onPressed: _ouvrirFormulaire,
      ),
    );
  }
}