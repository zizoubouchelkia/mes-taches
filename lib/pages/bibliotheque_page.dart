import 'package:flutter/material.dart';

import '../models/livre.dart';
import '../widgets/statut_livre.dart';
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

  final _controleurRecherche = TextEditingController();
  String _recherche = '';

  @override
  void dispose() {
    _controleurRecherche.dispose();
    super.dispose();
  }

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

  void _naviguer(String choix) {
    switch (choix) {
      case 'À lire':
        _ouvrirPage(
          ALirePage(
            livres: _livres,
            ouvrirFiche: _ouvrirFiche,
          ),
        );
        break;

      case 'En cours':
        _ouvrirPage(
          EnCoursPage(
            livres: _livres,
            ouvrirFiche: _ouvrirFiche,
          ),
        );
        break;

      case 'Terminés':
        _ouvrirPage(
          TerminesPage(
            livres: _livres,
            ouvrirFiche: _ouvrirFiche,
          ),
        );
        break;

      case 'Bilan':
        _ouvrirPage(
          BilanPage(livres: _livres),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final petitEcran =
        MediaQuery.of(context).size.width < 650;

    final recherche = _recherche.trim().toLowerCase();

    final livresFiltres = _livres.where((livre) {
      return livre.titre.toLowerCase().contains(recherche) ||
          livre.auteur.toLowerCase().contains(recherche);
    }).toList();

    const menus = [
      'À lire',
      'En cours',
      'Terminés',
      'Bilan',
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5EE),
      appBar: AppBar(
        title: const Text('Ma bibliothèque'),
        backgroundColor: const Color(0xFF23344B),
        foregroundColor: Colors.white,
        actions: [
          if (petitEcran)
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert),
              tooltip: 'Navigation',
              onSelected: _naviguer,
              itemBuilder: (context) => menus
                  .map(
                    (menu) => PopupMenuItem<String>(
                      value: menu,
                      child: Text(menu),
                    ),
                  )
                  .toList(),
            )
          else
            ...menus.map(
              (menu) => TextButton(
                onPressed: () => _naviguer(menu),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white,
                ),
                child: Text(menu),
              ),
            ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controleurRecherche,
              decoration: InputDecoration(
                hintText: 'Rechercher un livre ou un auteur...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _controleurRecherche.clear();
                    setState(() {
                      _recherche = '';
                    });
                  },
                ),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (valeur) {
                setState(() {
                  _recherche = valeur;
                });
              },
            ),
          ),
          Expanded(
            child: livresFiltres.isEmpty
                ? const Center(
                    child: Text('Aucun livre trouvé.'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(
                      16, 0, 16, 88,
                    ),
                    itemCount: livresFiltres.length,
                    itemBuilder: (context, index) {
                      final livre = livresFiltres[index];

                      return Card(
                        child: ListTile(
                          leading: const Icon(Icons.menu_book),
                          title: Text(livre.titre),
                          subtitle: Text(livre.auteur),
                          trailing: StatutLivre(
                            statut: livre.statut,
                          ),
                          onTap: () => _ouvrirFiche(livre),
                        ),
                      );
                    },
                  ),
          ),
        ],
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