import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/panier_controller.dart';

class PanierScreen extends StatelessWidget {
  const PanierScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = Get.find<PanierController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Mon panier')),
      body: Obx(() {
        if (p.lignes.isEmpty) {
          return const Center(child: Text('Votre panier est vide'));
        }
        return ListView(
          children: [
            for (final l in p.lignes)
              ListTile(
                title: Text(
                  l.produit.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Text(
                  '${l.quantite} × ${l.produit.price.toStringAsFixed(2)} \$',
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: () => p.retirer(l.produit),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: () => p.ajouter(l.produit),
                    ),
                  ],
                ),
              ),
          ],
        );
      }),
      bottomNavigationBar: Obx(
        () => SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Total : ${p.total.toStringAsFixed(2)} \$',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                FilledButton.icon(
                  onPressed: p.lignes.isEmpty
                      ? null
                      : () {
                          p.commander();
                          Get.snackbar('Commande', 'Commande validée');
                        },
                  icon: const Icon(Icons.check),
                  label: const Text('Commander'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
