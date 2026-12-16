import 'dart:io' show HttpException;
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:boutique/services/product_api.dart';

void main() {
  test('fetchAll convertit le JSON en produits', () async {
    final client = MockClient(
      (requete) async => http.Response(
        '[{"id":1,"title":"Sac","price":35,"category":"bags",'
        '"image":"","rating":{"rate":4.5,"count":10}}]',
        200,
      ),
    );
    final produits = await ProductApi(client: client).fetchAll();
    expect(produits.single.price, 35.0);
    expect(produits.single.rate, 4.5);
  });

  test('fetchAll lève une HttpException si statut 500', () {
    final api = ProductApi(
      client: MockClient((_) async => http.Response('', 500)),
    );
    expect(api.fetchAll(), throwsA(isA<HttpException>()));
  });

  test('fetchOne charge un produit par id', () async {
    final client = MockClient(
      (requete) async => http.Response(
        '{"id":3,"title":"Veste","price":55,"category":"clothing",'
        '"image":"","rating":{"rate":4.7,"count":25}}',
        200,
      ),
    );
    final produit = await ProductApi(client: client).fetchOne(3);
    expect(produit.id, 3);
    expect(produit.title, 'Veste');
    expect(produit.price, 55.0);
    expect(produit.rate, 4.7);
  });
}
