# Ma bibliothèque

## Présentation

**Ma bibliothèque** est une application Flutter permettant de gérer une collection personnelle de livres et de suivre leur progression de lecture.

L'application permet d'ajouter, modifier, supprimer, rechercher et classer des livres selon leur statut de lecture.

## Fonctionnalités

- Ajouter un livre
- Modifier un livre
- Supprimer un livre avec confirmation
- Consulter la fiche détaillée d'un livre
- Ajouter une description
- Ajouter le genre du livre
- Ajouter l'année de publication
- Ajouter une image de couverture
- Rechercher un livre par titre, auteur ou genre
- Classer les livres selon trois statuts :
  - À lire
  - En cours
  - Terminé
- Consulter les livres par catégorie
- Consulter un bilan de lecture
- Afficher la progression de lecture
- Sauvegarder les livres localement
- Conserver les données après le redémarrage de l'application
- Interface responsive pour ordinateur et mobile

## Technologies utilisées

- Flutter
- Dart
- Material Design
- SharedPreferences
- Git
- GitHub

## Structure principale du projet

```text
lib/
├── models/
│   └── livre.dart
├── pages/
│   ├── a_lire_page.dart
│   ├── bibliotheque_page.dart
│   ├── bilan_page.dart
│   ├── en_cours_page.dart
│   ├── fiche_livre_page.dart
│   ├── formulaire_livre_page.dart
│   └── termines_page.dart
├── services/
│   └── stockage_livres.dart
├── widgets/
│   ├── liste_livres_par_statut.dart
│   └── statut_livre.dart
└── main.dart
```

## Installation

Installer les dépendances :

```bash
flutter pub get
```

## Lancement

Pour lancer l'application dans Google Chrome :

```bash
flutter run -d chrome --web-port=8080
```

Le port `8080` est utilisé afin de conserver le même stockage local dans le navigateur.

## Tests

Pour lancer les tests automatisés :

```bash
flutter test
```

Résultat final :

```text
+5: All tests passed!
```

Les tests vérifient notamment :

- la création du modèle `Livre`
- la conversion JSON
- la sauvegarde et le chargement des données
- l'affichage de la bibliothèque
- la recherche par titre

## Analyse du projet

Pour analyser le code :

```bash
flutter analyze
```

Le projet ne contient pas d'erreur bloquante. Certaines informations affichées par Flutter concernent des API dépréciées dans les versions récentes du framework.

## Sauvegarde des données

Les livres sont sauvegardés localement grâce à `SharedPreferences`.

Les données suivantes sont enregistrées :

- titre
- auteur
- statut
- description
- genre
- année
- URL de l'image de couverture

## Auteur

**Zineddine Bouchelkia**

Numéro étudiant : **300158052**

Collège Boréal

Programme : Techniques des systèmes informatiques