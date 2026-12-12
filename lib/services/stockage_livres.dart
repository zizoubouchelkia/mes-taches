import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/livre.dart';

class StockageLivres {
  static const String _cle = 'bibliotheque_livres';

  static Future<void> sauvegarder(List<Livre> livres) async {
    final preferences = await SharedPreferences.getInstance();

    final donnees = jsonEncode(
      livres.map((livre) => livre.toJson()).toList(),
    );

    await preferences.setString(_cle, donnees);
  }

  static Future<List<Livre>?> charger() async {
    final preferences = await SharedPreferences.getInstance();

    final donnees = preferences.getString(_cle);

    if (donnees == null) {
      return null;
    }

    final liste = jsonDecode(donnees) as List;

    return liste
        .map((element) => Livre.fromJson(
              element as Map<String, dynamic>,
            ))
        .toList();
  }
}