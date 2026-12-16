import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/favoris_controller.dart';
import 'controllers/panier_controller.dart';
import 'controllers/product_controller.dart';
import 'screens/product_list_screen.dart';
import 'services/product_api.dart';

void main() => runApp(const BoutiqueApp());

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ProductApi());
    Get.put(ProductController(Get.find<ProductApi>()));
    Get.put(FavorisController());
    Get.put(PanierController());
  }
}

class BoutiqueApp extends StatelessWidget {
  const BoutiqueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Boutique',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF0175C2)),
      initialBinding: AppBinding(),
      home: const ProductListScreen(),
    );
  }
}
