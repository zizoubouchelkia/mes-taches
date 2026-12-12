import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter_application_project/pages/bibliotheque_page.dart';
import 'package:flutter_application_project/models/livre.dart';
import 'package:flutter_application_project/services/stockage_livres.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('Creation du modele Livre', () {
    const livre = Livre(
      titre: 'Le Petit Prince',
      auteur: 'Antoine de Saint-Exupéry',
      statut: 'En cours',
    );

    expect(livre.titre, 'Le Petit Prince');
    expect(livre.auteur, 'Antoine de Saint-Exupéry');
    expect(livre.statut, 'En cours');
  });

  test('Conversion JSON du livre', () {
    const livre = Livre(
      titre: "L'Étranger",
      auteur: 'Albert Camus',
      statut: 'Terminé',
      description: 'Roman',
      genre: 'Roman',
      annee: '1942',
      imageUrl: '',
    );

    final resultat = Livre.fromJson(
      livre.toJson(),
    );

    expect(resultat.titre, livre.titre);
    expect(resultat.auteur, livre.auteur);
    expect(resultat.statut, livre.statut);
    expect(
      resultat.description,
      livre.description,
    );
    expect(resultat.genre, livre.genre);
    expect(resultat.annee, livre.annee);
  });

  test(
    'Sauvegarde et chargement des livres',
    () async {
      const livres = [
        Livre(
          titre: "L'Étranger",
          auteur: 'Albert Camus',
          statut: 'Terminé',
          genre: 'Roman',
          annee: '1942',
        ),
      ];

      await StockageLivres.sauvegarder(
        livres,
      );

      final resultat =
          await StockageLivres.charger();

      expect(resultat, isNotNull);
      expect(resultat!.length, 1);
      expect(
        resultat.first.titre,
        "L'Étranger",
      );
      expect(
        resultat.first.statut,
        'Terminé',
      );
      expect(
        resultat.first.genre,
        'Roman',
      );
    },
  );

  testWidgets(
    'Affichage de la bibliotheque',
    (tester) async {
      await tester.binding.setSurfaceSize(
        const Size(1200, 900),
      );

      addTearDown(() async {
        await tester.binding.setSurfaceSize(
          null,
        );
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: BibliothequePage(),
        ),
      );

      await tester.pumpAndSettle();

      expect(
        find.text('Ma bibliothèque'),
        findsOneWidget,
      );

      expect(
        find.text('Le Petit Prince'),
        findsWidgets,
      );

      expect(
        find.text('Le Fils du pauvre'),
        findsWidgets,
      );

      expect(
        find.text('Ajouter un livre'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Recherche par titre',
    (tester) async {
      await tester.binding.setSurfaceSize(
        const Size(1200, 900),
      );

      addTearDown(() async {
        await tester.binding.setSurfaceSize(
          null,
        );
      });

      await tester.pumpWidget(
        const MaterialApp(
          home: BibliothequePage(),
        ),
      );

      await tester.pumpAndSettle();

      await tester.enterText(
        find.byType(TextField),
        'Petit Prince',
      );

      await tester.pumpAndSettle();

      expect(
        find.text('Le Petit Prince'),
        findsWidgets,
      );

      expect(
        find.text('Le Fils du pauvre'),
        findsNothing,
      );
    },
  );
}