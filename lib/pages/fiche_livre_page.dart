import 'package:flutter/material.dart';

import '../models/livre.dart';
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
        builder: (context) => FormulaireLivrePage(livreInitial: _livre),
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

  Future<void> _demanderSuppression() async {
    final confirmation = await showDialog<bool>(
      context: context,
      builder: (contexteDialogue) {
        final couleurs = Theme.of(contexteDialogue).colorScheme;

        return AlertDialog(
          title: const Text('Supprimer ce livre ?'),
          content: Text('Retirer « ${_livre.titre} » de ta bibliothèque ?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(contexteDialogue, false),
              child: const Text('Annuler'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(contexteDialogue, true),
              style: FilledButton.styleFrom(
                backgroundColor: couleurs.error,
                foregroundColor: couleurs.onError,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5EE),
      appBar: AppBar(
        leadingWidth: 80,
        leading: TextButton(
          onPressed: () => Navigator.pop(context),
          style: TextButton.styleFrom(foregroundColor: Colors.white),
          child: const Text('Retour'),
        ),
        title: const Text('Fiche du livre'),
        backgroundColor: const Color(0xFF23344B),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                _livre.titre,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      title: const Text('Auteur'),
                      subtitle: Text(_livre.auteur),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      title: const Text('Statut de lecture'),
                      subtitle: Text(_livre.statut),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _modifierLivre,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF23344B),
                  foregroundColor: Colors.white,
                ),
                child: const Text('Modifier le livre'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: _demanderSuppression,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.error,
                ),
                child: const Text('Supprimer le livre'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}