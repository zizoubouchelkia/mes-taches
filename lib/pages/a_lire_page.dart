import 'package:flutter/material.dart';

import '../models/livre.dart';

class ALirePage extends StatefulWidget {
  const ALirePage({
    super.key,
    required this.livres,
    required this.ouvrirFiche,
  });

  final List<Livre> livres;
  final Future<void> Function(Livre livre) ouvrirFiche;

  @override
  State<ALirePage> createState() => _ALirePageState();
}

class _ALirePageState extends State<ALirePage> {
  late List<Livre> _livresALire;

  List<Livre> _filtrerLivres() {
    return widget.livres.where((livre) => livre.statut == 'À lire').toList();
  }

  @override
  void initState() {
    super.initState();
    _livresALire = _filtrerLivres();
  }

  Future<void> _consulterLivre(Livre livre) async {
    await widget.ouvrirFiche(livre);

    if (!mounted) {
      return;
    }

    // Le livre a pu être modifié ou supprimé depuis sa fiche.
    setState(() {
      _livresALire = _filtrerLivres();
    });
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
        title: const Text('À lire'),
        backgroundColor: const Color(0xFF23344B),
        foregroundColor: Colors.white,
      ),
      body: _livresALire.isEmpty
          ? const Center(
              child: Text('Aucun livre à lire pour le moment.'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _livresALire.length,
              itemBuilder: (context, index) {
                final livre = _livresALire[index];

                return Card(
                  child: ListTile(
                    title: Text(livre.titre),
                    subtitle: Text(livre.auteur),
                    onTap: () => _consulterLivre(livre),
                  ),
                );
              },
            ),
    );
  }
}