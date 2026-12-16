import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/favoris_controller.dart';
import '../controllers/panier_controller.dart';
import '../controllers/product_controller.dart';
import '../widgets/carte_produit.dart';
import '../widgets/ecran_erreur.dart';
import 'panier_screen.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProductController>();
    final f = Get.find<FavorisController>();
    final panier = Get.find<PanierController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Boutique'),
        actions: [
          Obx(
            () => Badge(
              label: Text('${f.nombre}'),
              isLabelVisible: f.nombre > 0,
              child: const Icon(Icons.favorite),
            ),
          ),
          const SizedBox(width: 12),
          Obx(
            () => IconButton(
              onPressed: () => Get.to(() => const PanierScreen()),
              icon: Badge(
                label: Text('${panier.nombre}'),
                isLabelVisible: panier.nombre > 0,
                child: const Icon(Icons.shopping_cart),
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Obx(() {
        if (c.chargement.value && c.produits.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        final erreur = c.erreur.value;
        if (erreur != null && c.produits.isEmpty) {
          return EcranErreur(message: erreur, onRetry: c.rafraichir);
        }
        return RefreshIndicator(
          onRefresh: c.rafraichir,
          child: ListView.builder(
            itemCount: c.produits.length,
            itemBuilder: (context, i) => CarteProduit(
              key: ValueKey(c.produits[i].id),
              produit: c.produits[i],
            ),
          ),
        );
      }),
    );
  }
}
