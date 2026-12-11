import 'package:flutter/material.dart';

class AjouterLivrePage extends StatelessWidget {
  const AjouterLivrePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F5EE),
      appBar: AppBar(
        title: const Text('Ajouter un livre'),
        backgroundColor: const Color(0xFF23344B),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Titre du livre',
                      border: OutlineInputBorder(),
                    ),
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Auteur',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const DropdownMenu<String>(
                    label: Text('Statut de lecture'),
                    initialSelection: 'À lire',
                    dropdownMenuEntries: [
                      DropdownMenuEntry(value: 'À lire', label: 'À lire'),
                      DropdownMenuEntry(value: 'En cours', label: 'En cours'),
                      DropdownMenuEntry(value: 'Terminé', label: 'Terminé'),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}