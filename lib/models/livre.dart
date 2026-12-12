class Livre {
  final String titre;
  final String auteur;
  final String statut;

  const Livre({
    required this.titre,
    required this.auteur,
    required this.statut,
  });

  Map<String, dynamic> toJson() {
    return {
      'titre': titre,
      'auteur': auteur,
      'statut': statut,
    };
  }

  factory Livre.fromJson(Map<String, dynamic> json) {
    return Livre(
      titre: json['titre'] as String,
      auteur: json['auteur'] as String,
      statut: json['statut'] as String,
    );
  }
}