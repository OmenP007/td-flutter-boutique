import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/favoris_controller.dart';
import '../models/product.dart';
import '../screens/detail_screen.dart';

class CarteProduit extends StatelessWidget {
  const CarteProduit({super.key, required this.produit});

  final Product produit;

  @override
  Widget build(BuildContext context) {
    final f = Get.find<FavorisController>();
    return Card(
      child: InkWell(
        onTap: () => Get.to(() => DetailScreen(id: produit.id)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Image.network(
                produit.image,
                width: 56,
                height: 56,
                errorBuilder: (c, e, s) =>
                    const Icon(Icons.image_not_supported),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  produit.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Text('${produit.price.toStringAsFixed(2)} \$'),
              Obx(
                () => IconButton(
                  icon: Icon(
                    f.estFavori(produit.id)
                        ? Icons.favorite
                        : Icons.favorite_border,
                  ),
                  color: Colors.red,
                  onPressed: () => f.basculer(produit.id),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
