import 'package:flutter/material.dart';

import '../models/livre.dart';

class FormulaireLivrePage extends StatefulWidget {
  const FormulaireLivrePage({super.key, this.livreInitial});

  final Livre? livreInitial;

  @override
  State<FormulaireLivrePage> createState() => _FormulaireLivrePageState();
}

class _FormulaireLivrePageState extends State<FormulaireLivrePage> {
  final _cleFormulaire = GlobalKey<FormState>();

  String _titre = '';
  String _auteur = '';
  late String _statut;

  @override
  void initState() {
    super.initState();
    _statut = widget.livreInitial?.statut ?? 'À lire';
  }

  String? _verifierChamp(String? texte, String message) {
    if (texte == null || texte.trim().isEmpty) {
      return message;
    }
    return null;
  }

  void _enregistrerLivre() {
    final formulaire = _cleFormulaire.currentState;

    if (formulaire == null || !formulaire.validate()) {
      return;
    }

    formulaire.save();

    final livre = Livre(
      titre: _titre,
      auteur: _auteur,
      statut: _statut,
    );

    Navigator.pop<Livre>(context, livre);
  }

  @override
  Widget build(BuildContext context) {
    final livreInitial = widget.livreInitial;
    final modification = livreInitial != null;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5EE),
      appBar: AppBar(
        leadingWidth: 84,
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          style: TextButton.styleFrom(foregroundColor: Colors.white),
          child: const Text('Annuler'),
        ),
        title: Text(modification ? 'Modifier un livre' : 'Ajouter un livre'),
        backgroundColor: const Color(0xFF23344B),
        foregroundColor: Colors.white,
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Form(
            key: _cleFormulaire,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    initialValue: livreInitial?.titre,
                    decoration: const InputDecoration(
                      labelText: 'Titre du livre',
                      border: OutlineInputBorder(),
                    ),
                    textInputAction: TextInputAction.next,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (texte) =>
                        _verifierChamp(texte, 'Saisis le titre du livre.'),
                    onSaved: (texte) {
                      _titre = texte?.trim() ?? '';
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    initialValue: livreInitial?.auteur,
                    decoration: const InputDecoration(
                      labelText: 'Auteur',
                      border: OutlineInputBorder(),
                    ),
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    validator: (texte) =>
                        _verifierChamp(texte, "Saisis le nom de l'auteur."),
                    onSaved: (texte) {
                      _auteur = texte?.trim() ?? '';
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownMenu<String>(
                    label: const Text('Statut de lecture'),
                    initialSelection: _statut,
                    dropdownMenuEntries: const [
                      DropdownMenuEntry(value: 'À lire', label: 'À lire'),
                      DropdownMenuEntry(value: 'En cours', label: 'En cours'),
                      DropdownMenuEntry(value: 'Terminé', label: 'Terminé'),
                    ],
                    onSelected: (valeur) {
                      if (valeur != null) {
                        setState(() => _statut = valeur);
                      }
                    },
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: _enregistrerLivre,
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF23344B),
                      foregroundColor: Colors.white,
                    ),
                    child: Text(
                      modification ? 'Enregistrer les modifications' : 'Enregistrer',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}