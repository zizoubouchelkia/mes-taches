import 'package:flutter/material.dart';

import '../models/livre.dart';

class FormulaireLivrePage extends StatefulWidget {
  const FormulaireLivrePage({
    super.key,
    this.livreInitial,
  });

  final Livre? livreInitial;

  @override
  State<FormulaireLivrePage> createState() =>
      _FormulaireLivrePageState();
}

class _FormulaireLivrePageState
    extends State<FormulaireLivrePage> {
  final _cleFormulaire = GlobalKey<FormState>();

  String _titre = '';
  String _auteur = '';
  String _description = '';
  String _genre = '';
  String _annee = '';
  String _imageUrl = '';

  late String _statut;

  @override
  void initState() {
    super.initState();

    _statut =
        widget.livreInitial?.statut ?? 'À lire';
  }

  String? _verifierChamp(
    String? texte,
    String message,
  ) {
    if (texte == null || texte.trim().isEmpty) {
      return message;
    }

    return null;
  }

  void _enregistrerLivre() {
    final formulaire =
        _cleFormulaire.currentState;

    if (formulaire == null ||
        !formulaire.validate()) {
      return;
    }

    formulaire.save();

    final livre = Livre(
      titre: _titre,
      auteur: _auteur,
      statut: _statut,
      description: _description,
      genre: _genre,
      annee: _annee,
      imageUrl: _imageUrl,
    );

    Navigator.pop<Livre>(
      context,
      livre,
    );
  }

  @override
  Widget build(BuildContext context) {
    final livreInitial =
        widget.livreInitial;

    final modification =
        livreInitial != null;

    return Scaffold(
      backgroundColor:
          const Color(0xFFF6F3EC),
      appBar: AppBar(
        leadingWidth: 84,
        leading: TextButton(
          onPressed: () =>
              Navigator.pop(context),
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
          ),
          child: const Text('Annuler'),
        ),
        title: Text(
          modification
              ? 'Modifier un livre'
              : 'Ajouter un livre',
        ),
        backgroundColor:
            const Color(0xFF1F3552),
        foregroundColor: Colors.white,
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(
            maxWidth: 650,
          ),
          child: Form(
            key: _cleFormulaire,
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.all(24),
              child: Card(
                elevation: 3,
                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .stretch,
                    children: [
                      const Text(
                        'Informations du livre',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight:
                              FontWeight.bold,
                          color:
                              Color(0xFF1F3552),
                        ),
                      ),
                      const SizedBox(
                        height: 24,
                      ),

                      TextFormField(
                        initialValue:
                            livreInitial
                                ?.titre,
                        decoration:
                            const InputDecoration(
                          labelText:
                              'Titre du livre',
                          prefixIcon:
                              Icon(
                            Icons.book,
                          ),
                          border:
                              OutlineInputBorder(),
                        ),
                        validator: (texte) =>
                            _verifierChamp(
                          texte,
                          'Saisis le titre.',
                        ),
                        onSaved: (texte) {
                          _titre =
                              texte?.trim() ??
                                  '';
                        },
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      TextFormField(
                        initialValue:
                            livreInitial
                                ?.auteur,
                        decoration:
                            const InputDecoration(
                          labelText:
                              'Auteur',
                          prefixIcon:
                              Icon(
                            Icons.person,
                          ),
                          border:
                              OutlineInputBorder(),
                        ),
                        validator: (texte) =>
                            _verifierChamp(
                          texte,
                          "Saisis le nom de l'auteur.",
                        ),
                        onSaved: (texte) {
                          _auteur =
                              texte?.trim() ??
                                  '';
                        },
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      TextFormField(
                        initialValue:
                            livreInitial
                                ?.genre,
                        decoration:
                            const InputDecoration(
                          labelText:
                              'Genre',
                          hintText:
                              'Roman, Science-fiction...',
                          prefixIcon:
                              Icon(
                            Icons.category,
                          ),
                          border:
                              OutlineInputBorder(),
                        ),
                        onSaved: (texte) {
                          _genre =
                              texte?.trim() ??
                                  '';
                        },
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      TextFormField(
                        initialValue:
                            livreInitial
                                ?.annee,
                        keyboardType:
                            TextInputType.number,
                        decoration:
                            const InputDecoration(
                          labelText:
                              'Année de publication',
                          prefixIcon:
                              Icon(
                            Icons.calendar_month,
                          ),
                          border:
                              OutlineInputBorder(),
                        ),
                        onSaved: (texte) {
                          _annee =
                              texte?.trim() ??
                                  '';
                        },
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      TextFormField(
                        initialValue:
                            livreInitial
                                ?.imageUrl,
                        decoration:
                            const InputDecoration(
                          labelText:
                              'URL de la couverture',
                          hintText:
                              'https://...',
                          prefixIcon:
                              Icon(
                            Icons.image,
                          ),
                          border:
                              OutlineInputBorder(),
                        ),
                        onSaved: (texte) {
                          _imageUrl =
                              texte?.trim() ??
                                  '';
                        },
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      TextFormField(
                        initialValue:
                            livreInitial
                                ?.description,
                        maxLines: 4,
                        decoration:
                            const InputDecoration(
                          labelText:
                              'Description',
                          hintText:
                              'Résumé ou description du livre...',
                          alignLabelWithHint:
                              true,
                          prefixIcon:
                              Icon(
                            Icons.description,
                          ),
                          border:
                              OutlineInputBorder(),
                        ),
                        onSaved: (texte) {
                          _description =
                              texte?.trim() ??
                                  '';
                        },
                      ),

                      const SizedBox(
                        height: 18,
                      ),

                      DropdownMenu<String>(
                        width: double.infinity,
                        label: const Text(
                          'Statut de lecture',
                        ),
                        initialSelection:
                            _statut,
                        dropdownMenuEntries:
                            const [
                          DropdownMenuEntry(
                            value: 'À lire',
                            label: 'À lire',
                          ),
                          DropdownMenuEntry(
                            value: 'En cours',
                            label: 'En cours',
                          ),
                          DropdownMenuEntry(
                            value: 'Terminé',
                            label: 'Terminé',
                          ),
                        ],
                        onSelected:
                            (valeur) {
                          if (valeur !=
                              null) {
                            setState(() {
                              _statut =
                                  valeur;
                            });
                          }
                        },
                      ),

                      const SizedBox(
                        height: 28,
                      ),

                      SizedBox(
                        height: 52,
                        child: FilledButton.icon(
                          onPressed:
                              _enregistrerLivre,
                          icon: const Icon(
                            Icons.save,
                          ),
                          style:
                              FilledButton.styleFrom(
                            backgroundColor:
                                const Color(
                              0xFF1F3552,
                            ),
                            foregroundColor:
                                Colors.white,
                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                12,
                              ),
                            ),
                          ),
                          label: Text(
                            modification
                                ? 'Enregistrer les modifications'
                                : 'Ajouter le livre',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}