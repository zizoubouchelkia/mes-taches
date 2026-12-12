import 'package:flutter/material.dart';

import '../models/livre.dart';
import '../services/stockage_livres.dart';
import 'a_lire_page.dart';
import 'bilan_page.dart';
import 'en_cours_page.dart';
import 'fiche_livre_page.dart';
import 'formulaire_livre_page.dart';
import 'termines_page.dart';

class BibliothequePage extends StatefulWidget {
  const BibliothequePage({super.key});

  @override
  State<BibliothequePage> createState() =>
      _BibliothequePageState();
}

class _BibliothequePageState extends State<BibliothequePage> {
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
    const Livre(
      titre: "L'Étranger",
      auteur: 'Albert Camus',
      statut: 'Terminé',
    ),
  ];

  final TextEditingController _controleurRecherche =
      TextEditingController();

  String _recherche = '';
  bool _chargement = true;

  @override
  void initState() {
    super.initState();
    _chargerLivres();
  }

  @override
  void dispose() {
    _controleurRecherche.dispose();
    super.dispose();
  }

  Future<void> _chargerLivres() async {
    try {
      final livresSauvegardes = await StockageLivres.charger();

      if (!mounted) return;

      setState(() {
        if (livresSauvegardes != null &&
            livresSauvegardes.isNotEmpty) {
          _livres
            ..clear()
            ..addAll(livresSauvegardes);
        }

        _chargement = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _chargement = false;
      });
    }
  }

  Future<void> _sauvegarderLivres() async {
    try {
      await StockageLivres.sauvegarder(_livres);
    } catch (_) {}
  }

  Future<void> _ouvrirFormulaire() async {
    final nouveauLivre = await Navigator.push<Livre>(
      context,
      MaterialPageRoute<Livre>(
        builder: (context) => const FormulaireLivrePage(),
      ),
    );

    if (!mounted || nouveauLivre == null) {
      return;
    }

    setState(() {
      _livres.add(nouveauLivre);
    });

    await _sauvegarderLivres();
  }

  Future<void> _ouvrirFiche(Livre livre) async {
    final index = _livres.indexOf(livre);

    if (index == -1) return;

    final livreASupprimer = await Navigator.push<Livre>(
      context,
      MaterialPageRoute<Livre>(
        builder: (context) => FicheLivrePage(
          livre: livre,
          onModification: (livreModifie) {
            if (!mounted) return;

            setState(() {
              _livres[index] = livreModifie;
            });

            _sauvegarderLivres();
          },
        ),
      ),
    );

    if (!mounted || livreASupprimer == null) {
      return;
    }

    setState(() {
      _livres.removeAt(index);
    });

    await _sauvegarderLivres();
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
          BilanPage(
            livres: _livres,
          ),
        );
        break;
    }
  }

  int _compter(String statut) {
    return _livres
        .where((livre) => livre.statut == statut)
        .length;
  }

  Color _fondStatut(String statut) {
    switch (statut) {
      case 'À lire':
        return const Color(0xFFFFF3E0);

      case 'En cours':
        return const Color(0xFFE3F2FD);

      case 'Terminé':
        return const Color(0xFFE8F5E9);

      default:
        return const Color(0xFFF2F2F2);
    }
  }

  Color _texteStatut(String statut) {
    switch (statut) {
      case 'À lire':
        return const Color(0xFFEF6C00);

      case 'En cours':
        return const Color(0xFF1565C0);

      case 'Terminé':
        return const Color(0xFF2E7D32);

      default:
        return Colors.grey;
    }
  }

  Widget _badgeStatut(String statut) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: _fondStatut(statut),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        statut,
        style: TextStyle(
          color: _texteStatut(statut),
          fontWeight: FontWeight.bold,
          fontSize: 11,
        ),
      ),
    );
  }

  Widget _statistique({
    required IconData icon,
    required String titre,
    required int nombre,
    required Color couleur,
  }) {
    return Container(
      width: 165,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: couleur.withOpacity(0.12),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(
              icon,
              color: couleur,
              size: 20,
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titre,
                style: const TextStyle(
                  color: Color(0xFF777169),
                  fontSize: 11,
                ),
              ),
              Text(
                '$nombre',
                style: const TextStyle(
                  color: Color(0xFF1E3653),
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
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
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.auto_stories_rounded,
              color: Colors.white,
              size: 36,
            ),
            const SizedBox(height: 12),
            Text(
              livre.titre,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              livre.auteur,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFFDCE6F3),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _couverture(Livre livre) {
    if (livre.imageUrl.trim().isEmpty) {
      return _couvertureParDefaut(livre);
    }

    return Image.network(
      livre.imageUrl,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) =>
          _couvertureParDefaut(livre),
    );
  }

  Widget _carteLivre(Livre livre) {
    return InkWell(
      onTap: () => _ouvrirFiche(livre),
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
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _couverture(livre),

                  Positioned(
                    right: 9,
                    top: 9,
                    child: _badgeStatut(
                      livre.statut,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(
                12,
                10,
                12,
                11,
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    livre.titre,
                    maxLines: 1,
                    overflow:
                        TextOverflow.ellipsis,
                    style: const TextStyle(
                      color:
                          Color(0xFF1E3653),
                      fontSize: 15,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    livre.auteur,
                    maxLines: 1,
                    overflow:
                        TextOverflow.ellipsis,
                    style: const TextStyle(
                      color:
                          Color(0xFF777169),
                      fontSize: 11,
                    ),
                  ),

                  if (livre.genre.isNotEmpty ||
                      livre.annee.isNotEmpty) ...[
                    const SizedBox(height: 7),

                    Text(
                      [
                        if (livre.genre.isNotEmpty)
                          livre.genre,
                        if (livre.annee.isNotEmpty)
                          livre.annee,
                      ].join(' • '),
                      maxLines: 1,
                      overflow:
                          TextOverflow.ellipsis,
                      style: const TextStyle(
                        color:
                            Color(0xFF8A857D),
                        fontSize: 10,
                      ),
                    ),
                  ],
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
    final largeur =
        MediaQuery.of(context).size.width;

    final mobile = largeur < 1000;

    final recherche =
        _recherche.trim().toLowerCase();

    final livresFiltres =
        _livres.where((livre) {
      return livre.titre
              .toLowerCase()
              .contains(recherche) ||
          livre.auteur
              .toLowerCase()
              .contains(recherche) ||
          livre.genre
              .toLowerCase()
              .contains(recherche) ||
          livre.statut
              .toLowerCase()
              .contains(recherche);
    }).toList();

    const menus = [
      'À lire',
      'En cours',
      'Terminés',
      'Bilan',
    ];

    return Scaffold(
      backgroundColor:
          const Color(0xFFF7F4EE),

      appBar: AppBar(
        toolbarHeight: 66,
        elevation: 0,
        backgroundColor:
            const Color(0xFF203A5C),
        foregroundColor: Colors.white,

        title: const Row(
          children: [
            Icon(
              Icons.local_library_rounded,
              size: 26,
            ),
            SizedBox(width: 10),
            Text(
              'Ma bibliothèque',
              style: TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),
          ],
        ),

        actions: [
          if (mobile)
            PopupMenuButton<String>(
              onSelected: _naviguer,
              itemBuilder: (context) =>
                  menus
                      .map(
                        (menu) =>
                            PopupMenuItem<String>(
                          value: menu,
                          child:
                              Text(menu),
                        ),
                      )
                      .toList(),
            )
          else
            ...menus.map(
              (menu) => TextButton(
                onPressed: () =>
                    _naviguer(menu),
                style:
                    TextButton.styleFrom(
                  foregroundColor:
                      Colors.white,
                ),
                child: Text(menu),
              ),
            ),

          const SizedBox(width: 8),
        ],
      ),

      body: _chargement
          ? const Center(
              child:
                  CircularProgressIndicator(),
            )
          : CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding:
                        const EdgeInsets
                            .fromLTRB(
                      28,
                      24,
                      28,
                      20,
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                      children: [
                        Container(
                          width: double.infinity,
                          padding:
                              const EdgeInsets
                                  .all(22),
                          decoration:
                              BoxDecoration(
                            gradient:
                                const LinearGradient(
                              colors: [
                                Color(
                                  0xFF203A5C,
                                ),
                                Color(
                                  0xFF315D89,
                                ),
                              ],
                            ),
                            borderRadius:
                                BorderRadius
                                    .circular(
                              22,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,
                            children: [
                              const Text(
                                'Bienvenue dans votre bibliothèque',
                                style:
                                    TextStyle(
                                  color:
                                      Colors.white,
                                  fontSize: 25,
                                  fontWeight:
                                      FontWeight
                                          .bold,
                                ),
                              ),

                              const SizedBox(
                                height: 6,
                              ),

                              const Text(
                                'Organisez vos livres et suivez votre progression de lecture.',
                                style:
                                    TextStyle(
                                  color:
                                      Colors.white70,
                                  fontSize: 14,
                                ),
                              ),

                              const SizedBox(
                                height: 18,
                              ),

                              SingleChildScrollView(
                                scrollDirection:
                                    Axis.horizontal,
                                child: Row(
                                  children: [
                                    _statistique(
                                      icon: Icons
                                          .library_books_outlined,
                                      titre:
                                          'Total',
                                      nombre:
                                          _livres
                                              .length,
                                      couleur:
                                          const Color(
                                        0xFF203A5C,
                                      ),
                                    ),

                                    const SizedBox(
                                      width: 10,
                                    ),

                                    _statistique(
                                      icon: Icons
                                          .bookmark_border,
                                      titre:
                                          'À lire',
                                      nombre:
                                          _compter(
                                        'À lire',
                                      ),
                                      couleur:
                                          Colors
                                              .orange,
                                    ),

                                    const SizedBox(
                                      width: 10,
                                    ),

                                    _statistique(
                                      icon: Icons
                                          .auto_stories_outlined,
                                      titre:
                                          'En cours',
                                      nombre:
                                          _compter(
                                        'En cours',
                                      ),
                                      couleur:
                                          Colors.blue,
                                    ),

                                    const SizedBox(
                                      width: 10,
                                    ),

                                    _statistique(
                                      icon: Icons
                                          .check_circle_outline,
                                      titre:
                                          'Terminés',
                                      nombre:
                                          _compter(
                                        'Terminé',
                                      ),
                                      couleur:
                                          Colors.green,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(
                          height: 22,
                        ),

                        TextField(
                          controller:
                              _controleurRecherche,
                          onChanged:
                              (valeur) {
                            setState(() {
                              _recherche =
                                  valeur;
                            });
                          },
                          decoration:
                              InputDecoration(
                            hintText:
                                'Rechercher un titre, un auteur ou un genre...',
                            prefixIcon:
                                const Icon(
                              Icons.search,
                            ),
                            suffixIcon:
                                _recherche
                                        .isEmpty
                                    ? null
                                    : IconButton(
                                        onPressed:
                                            () {
                                          _controleurRecherche
                                              .clear();

                                          setState(
                                              () {
                                            _recherche =
                                                '';
                                          });
                                        },
                                        icon:
                                            const Icon(
                                          Icons.close,
                                        ),
                                      ),
                            filled: true,
                            fillColor:
                                Colors.white,
                            border:
                                OutlineInputBorder(
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                16,
                              ),
                              borderSide:
                                  BorderSide
                                      .none,
                            ),
                            enabledBorder:
                                OutlineInputBorder(
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                16,
                              ),
                              borderSide:
                                  const BorderSide(
                                color: Color(
                                  0xFFE2DDD5,
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(
                          height: 22,
                        ),

                        Row(
                          children: [
                            const Text(
                              'Ma collection',
                              style:
                                  TextStyle(
                                color:
                                    Color(
                                  0xFF1E3653,
                                ),
                                fontSize: 24,
                                fontWeight:
                                    FontWeight
                                        .bold,
                              ),
                            ),

                            const Spacer(),

                            Text(
                              '${livresFiltres.length} résultat${livresFiltres.length > 1 ? 's' : ''}',
                              style:
                                  const TextStyle(
                                color:
                                    Color(
                                  0xFF7D776F,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                SliverPadding(
                  padding:
                      const EdgeInsets
                          .fromLTRB(
                    28,
                    0,
                    28,
                    110,
                  ),
                  sliver: SliverGrid(
                    delegate:
                        SliverChildBuilderDelegate(
                      (context, index) =>
                          _carteLivre(
                        livresFiltres[index],
                      ),
                      childCount:
                          livresFiltres.length,
                    ),

                    gridDelegate:
                        const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent:
                          270,
                      mainAxisSpacing: 18,
                      crossAxisSpacing: 18,
                      childAspectRatio:
                          0.78,
                    ),
                  ),
                ),
              ],
            ),

      floatingActionButton:
          FloatingActionButton.extended(
        onPressed: _ouvrirFormulaire,
        backgroundColor:
            const Color(0xFF203A5C),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label:
            const Text('Ajouter un livre'),
      ),
    );
  }
}
