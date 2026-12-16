import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/ligne_panier.dart';
import '../models/product.dart';

class PanierController extends GetxController {
  static const _clePrefs = 'panier_lignes';

  final lignes = <LignePanier>[].obs;
  SharedPreferences? _prefs;

  int get nombre => lignes.fold<int>(0, (n, l) => n + l.quantite);
  double get total =>
      lignes.fold<double>(0, (s, l) => s + l.produit.price * l.quantite);

  @override
  void onInit() {
    super.onInit();
    _charger();
    ever(lignes, (_) => _sauvegarder());
  }

  Future<void> _charger() async {
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    final brut = prefs.getString(_clePrefs);
    if (brut != null && lignes.isEmpty) {
      final List<dynamic> data = jsonDecode(brut);
      lignes.assignAll(
        data.map((j) => LignePanier.fromJson(j as Map<String, dynamic>)),
      );
    }
  }

  Future<void> _sauvegarder() async {
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    await prefs.setString(
      _clePrefs,
      jsonEncode(lignes.map((l) => l.toJson()).toList()),
    );
  }

  void ajouter(Product p) {
    final i = lignes.indexWhere((l) => l.produit.id == p.id);
    if (i < 0) {
      lignes.add(LignePanier(p, 1));
    } else {
      lignes[i] = lignes[i].avec(lignes[i].quantite + 1);
    }
  }

  void retirer(Product p) {
    final i = lignes.indexWhere((l) => l.produit.id == p.id);
    if (i < 0) return;
    final q = lignes[i].quantite - 1;
    if (q == 0) {
      lignes.removeAt(i);
    } else {
      lignes[i] = lignes[i].avec(q);
    }
  }

  void vider() => lignes.clear();

  void commander() => vider();
}
