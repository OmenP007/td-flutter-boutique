import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:boutique/controllers/panier_controller.dart';
import 'package:boutique/models/product.dart';

void main() {
  const sac = Product(
    id: 1,
    title: 'Sac',
    price: 35,
    category: 'bags',
    image: '',
    rate: 4.5,
  );

  setUp(() {
    Get.reset();
    SharedPreferences.setMockInitialValues({});
  });

  test('ajouter deux fois donne une quantité de 2', () {
    final p = PanierController();
    p.ajouter(sac);
    p.ajouter(sac);
    expect(p.lignes.single.quantite, 2);
    expect(p.total, 70.0);
  });

  test('retirer la dernière unité supprime la ligne', () {
    final p = PanierController()..ajouter(sac);
    p.retirer(sac);
    expect(p.lignes, isEmpty);
  });

  test('commander vide le panier', () {
    final p = PanierController()..ajouter(sac);
    p.commander();
    expect(p.lignes, isEmpty);
    expect(p.total, 0.0);
  });

  test('onInit restaure le panier et ever le sauvegarde', () async {
    SharedPreferences.setMockInitialValues({
      'panier_lignes': jsonEncode([
        {'produit': sac.toJson(), 'quantite': 2},
      ]),
    });

    final p = Get.put(PanierController());
    await Future<void>.delayed(Duration.zero);

    expect(p.lignes.length, 1);
    expect(p.lignes.single.quantite, 2);
    expect(p.lignes.single.produit.rate, 4.5);

    p.ajouter(sac);
    await Future<void>.delayed(Duration.zero);

    final prefs = await SharedPreferences.getInstance();
    final brut = prefs.getString('panier_lignes');
    expect(brut, isNotNull);
    final decoded = jsonDecode(brut!) as List<dynamic>;
    expect(decoded.single['quantite'], 3);
  });
}
