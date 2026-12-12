class Livre {
  final String titre;
  final String auteur;
  final String statut;
  final String description;
  final String genre;
  final String annee;
  final String imageUrl;

  const Livre({
    required this.titre,
    required this.auteur,
    required this.statut,
    this.description = '',
    this.genre = '',
    this.annee = '',
    this.imageUrl = '',
  });

  Map<String, dynamic> toJson() {
    return {
      'titre': titre,
      'auteur': auteur,
      'statut': statut,
      'description': description,
      'genre': genre,
      'annee': annee,
      'imageUrl': imageUrl,
    };
  }

  factory Livre.fromJson(Map<String, dynamic> json) {
    return Livre(
      titre: json['titre'] as String? ?? '',
      auteur: json['auteur'] as String? ?? '',
      statut: json['statut'] as String? ?? 'À lire',
      description: json['description'] as String? ?? '',
      genre: json['genre'] as String? ?? '',
      annee: json['annee'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
    );
  }
}