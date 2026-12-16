import 'package:get/get.dart';
import '../models/product.dart';
import '../services/product_api.dart';

class ProductController extends GetxController {
  ProductController(this._api);

  final ProductApi _api;

  final produits = <Product>[].obs;
  final chargement = false.obs;
  final erreur = RxnString();

  @override
  void onInit() {
    super.onInit();
    rafraichir();
  }

  Future<void> rafraichir() async {
    chargement.value = true;
    erreur.value = null;
    try {
      produits.assignAll(await _api.fetchAll());
    } catch (e) {
      erreur.value = 'Impossible de charger les produits';
    } finally {
      chargement.value = false;
    }
  }
}
