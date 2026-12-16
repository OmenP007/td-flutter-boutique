import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:boutique/controllers/favoris_controller.dart';
import 'package:boutique/controllers/panier_controller.dart';
import 'package:boutique/controllers/product_controller.dart';
import 'package:boutique/screens/product_list_screen.dart';
import 'package:boutique/services/product_api.dart';

void main() {
  setUp(() {
    Get.reset();
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Affiche la liste, ajoute au panier depuis le détail et commande', (
    tester,
  ) async {
    final api = ProductApi(
      client: MockClient((requete) async {
        if (requete.url.path.endsWith('/1')) {
          return http.Response(
            '{"id":1,"title":"Sac à dos","price":35.5,"category":"bags",'
            '"image":"https://example.com/a.png","rating":{"rate":4.2,"count":5}}',
            200,
          );
        }
        return http.Response(
          '[{"id":1,"title":"Sac à dos","price":35.5,"category":"bags",'
          '"image":"https://example.com/a.png","rating":{"rate":4.2,"count":5}}]',
          200,
        );
      }),
    );

    Get.put(api);
    Get.put(ProductController(api));
    Get.put(FavorisController());
    final panier = Get.put(PanierController());

    await tester.pumpWidget(const GetMaterialApp(home: ProductListScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Boutique'), findsOneWidget);
    expect(find.text('Sac à dos'), findsOneWidget);
    expect(find.text('35.50 \$'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsNWidgets(2));

    await tester.tap(find.text('Sac à dos'));
    await tester.pumpAndSettle();

    expect(find.text('Détail'), findsOneWidget);
    expect(find.text('Note : 4.2 / 5'), findsOneWidget);

    await tester.tap(find.text('Ajouter au panier'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    expect(panier.nombre, 1);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.shopping_cart));
    await tester.pumpAndSettle();

    expect(find.text('Mon panier'), findsOneWidget);
    expect(find.text('Total : 35.50 \$'), findsOneWidget);

    await tester.tap(find.text('Commander'));
    await tester.pump();
    expect(find.text('Commande validée'), findsOneWidget);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    expect(panier.lignes, isEmpty);
    expect(find.text('Votre panier est vide'), findsOneWidget);
  });
}
