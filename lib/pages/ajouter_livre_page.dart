import 'package:flutter/material.dart';

import '../models/livre.dart';

class AjouterLivrePage extends StatefulWidget {
  const AjouterLivrePage({super.key});

  @override
  State<AjouterLivrePage> createState() => _AjouterLivrePageState();
}

class _AjouterLivrePageState extends State<AjouterLivrePage> {
  String _titre = '';
  String _auteur = '';
  String _statut = 'À lire';

  void _enregistrerLivre() {
    final livre = Livre(
      titre: _titre,
      auteur: _auteur,
      statut: _statut,
    );

    Navigator.pop<Livre>(context, livre);
  }

  @override
  Widget build(BuildContext context) {
    final peutEnregistrer = _titre.isNotEmpty && _auteur.isNotEmpty;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F5EE),
      appBar: AppBar(
        title: const Text('Ajouter un livre'),
        backgroundColor: const Color(0xFF23344B),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Titre du livre',
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.next,
                onChanged: (texte) {
                  setState(() => _titre = texte.trim());
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Auteur',
                  border: OutlineInputBorder(),
                ),
                onChanged: (texte) {
                  setState(() => _auteur = texte.trim());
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
                onPressed: peutEnregistrer ? _enregistrerLivre : null,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF23344B),
                  foregroundColor: Colors.white,
                ),
                child: const Text('Enregistrer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}