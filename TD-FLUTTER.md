# TD Flutter — Application Boutique (UIA MIAGE · Licence 3)

## Informations étudiant

- **Nom et Prénoms** : `[À compléter]`
- **Filière** : `[À compléter]`
- **Groupe** : `[À compléter]`
- **Lien GitHub** : https://github.com/OmenP007/td-flutter-boutique
- **Email de dépôt du TD** : `r4gamia@gmail.com`

---

## Présentation du projet

Application mobile Flutter **Boutique** (`ci.uia.boutique`) consommant l'API REST [`https://fakestoreapi.com/products`](https://fakestoreapi.com/products) avec **GetX**, gestion des **favoris**, du **panier persistant** et compilation en version **release**.

### Architecture (`lib/` : 5 dossiers, 12 fichiers)

```text
lib/
├── main.dart                          # GetMaterialApp + AppBinding (injection GetX)
├── models/
│   ├── product.dart                   # Modèle Product immuable + fromJson / toJson
│   └── ligne_panier.dart              # LignePanier immuable + avec() + fromJson / toJson
├── services/
│   └── product_api.dart               # ProductApi (fetchAll, fetchOne, HttpClient injectable)
├── controllers/
│   ├── product_controller.dart        # ProductController (produits, chargement, erreur, rafraichir)
│   ├── favoris_controller.dart        # FavorisController (RxSet<int> + SharedPreferences via onInit/ever)
│   └── panier_controller.dart         # PanierController (RxList<LignePanier> + SharedPreferences + commander)
├── screens/
│   ├── product_list_screen.dart       # Liste réactive Obx + RefreshIndicator + badges AppBar
│   ├── detail_screen.dart             # Détail produit + check mounted + Ajouter au panier
│   └── panier_screen.dart             # Panier + boutons -/+ + total + bouton Commander
└── widgets/
    ├── carte_produit.dart             # Carte produit réutilisable avec cœur Obx
    └── ecran_erreur.dart              # Écran d'erreur réutilisable avec bouton Réessayer
```

### Fonctionnalités réalisées (Étapes 1 à 16 + « À vous de jouer »)

1. **Modèle & API REST** : `Product` immuable avec parsing sûr (`as num` -> `.toDouble()`, `rating` nullable) et `ProductApi` avec délai de 10 s et injection de `http.Client`.
2. **Gestion d'état GetX** : `AppBinding` enregistré dans `GetMaterialApp.initialBinding`, contrôleurs `ProductController`, `FavorisController` et `PanierController`, reconstruction réactive via `Obx`.
3. **Navigation & cycle de vie** : navigation `Get.to`, vérification `if (!mounted) return;` après `await` dans `DetailScreen`.
4. **Persistance (`shared_preferences` + `ever()`)** :
   - `FavorisController` charge les IDs sauvegardés dans `onInit()` et sauvegarde à chaque modification via `ever(ids, ...)`.
   - `PanierController` charge les lignes JSON sauvegardées dans `onInit()` et sauvegarde à chaque modification via `ever(lignes, ...)`.
5. **Commande** : bouton **Commander** dans `PanierScreen` qui appelle `commander()` (`vider()`) et affiche une confirmation `Get.snackbar`.
6. **Version release** : permission `<uses-permission android:name="android.permission.INTERNET"/>` ajoutée dans `android/app/src/main/AndroidManifest.xml`.

---

## Erreur auto-simulée et corrigée (Persistance du panier)

### Erreur simulée (`lib/models/product.dart`)

Lors de l'ajout de `toJson()` pour la persistance `shared_preferences`, écrire `'rate': rate` à la racine de l'objet JSON au lieu de reproduire la structure imbriquée attendue par `Product.fromJson()` (`rating.rate`) :

```dart
Map<String, dynamic> toJson() => {
  'id': id,
  'title': title,
  'price': price,
  'category': category,
  'image': image,
  'rate': rate, // <- erreur : Product.fromJson lit j['rating']['rate']
};
```

**Sortie observée (`flutter test test/panier_controller_test.dart`) :**

```text
00:00 +3 -1: onInit restaure le panier et ever le sauvegarde [E]
  Expected: <4.5>
    Actual: <0.0>
```

**Pourquoi ça casse :** `Product.fromJson` lit `j['rating'] as Map<String, dynamic>?` puis `(rating?['rate'] as num?)?.toDouble() ?? 0`. Comme la clé `'rating'` est absente du JSON persisté, la note retombe silencieusement à `0.0` après rechargement depuis `SharedPreferences`.

### Correction

```diff
-    'rate': rate,
+    'rating': {'rate': rate},
```

**À retenir :** `toJson()` et `fromJson()` doivent rester symétriques pour que la sérialisation locale conserve toutes les propriétés du modèle.

---

## Vérifications

```bash
flutter analyze
flutter test
flutter build apk --release
```
