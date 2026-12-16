import 'product.dart';

class LignePanier {
  const LignePanier(this.produit, this.quantite);

  final Product produit;
  final int quantite;

  LignePanier avec(int q) => LignePanier(produit, q);

  factory LignePanier.fromJson(Map<String, dynamic> j) => LignePanier(
    Product.fromJson(j['produit'] as Map<String, dynamic>),
    j['quantite'] as int,
  );

  Map<String, dynamic> toJson() => {
    'produit': produit.toJson(),
    'quantite': quantite,
  };
}
