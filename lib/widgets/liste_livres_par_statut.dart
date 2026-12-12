import 'package:flutter/material.dart';

import '../models/livre.dart';

class ListeLivresParStatut extends StatefulWidget {
  const ListeLivresParStatut({
    super.key,
    required this.livres,
    required this.statut,
    required this.messageVide,
    required this.ouvrirFiche,
  });

  final List<Livre> livres;
  final String statut;
  final String messageVide;
  final Future<void> Function(Livre livre) ouvrirFiche;

  @override
  State<ListeLivresParStatut> createState() => _ListeLivresParStatutState();
}

class _ListeLivresParStatutState extends State<ListeLivresParStatut> {
  late List<Livre> _selection;

  List<Livre> _filtrer() {
    return widget.livres
        .where((livre) => livre.statut == widget.statut)
        .toList();
  }

  @override
  void initState() {
    super.initState();
    _selection = _filtrer();
  }

  Future<void> _consulterLivre(Livre livre) async {
    await widget.ouvrirFiche(livre);

    if (!mounted) {
      return;
    }

    // Le statut du livre a pu changer pendant la consultation.
    setState(() {
      _selection = _filtrer();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_selection.isEmpty) {
      return Center(child: Text(widget.messageVide));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _selection.length,
      itemBuilder: (context, index) {
        final livre = _selection[index];

        return Card(
          child: ListTile(
            title: Text(livre.titre),
            subtitle: Text(livre.auteur),
            onTap: () => _consulterLivre(livre),
          ),
        );
      },
    );
  }
}