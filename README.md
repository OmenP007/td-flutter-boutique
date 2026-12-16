# Boutique — TD Flutter (Licence 3 MIAGE · UIA)

## Informations étudiant

- **Nom et Prénoms** : `[À compléter]`
- **Filière** : `[À compléter]`
- **Groupe** : `[À compléter]`
- **Lien GitHub** : https://github.com/OmenP007/td-flutter-boutique
- **Email de dépôt** : `r4gamia@gmail.com`

Voir le détail complet du rendu (architecture, étapes du tutoriel, persistance `shared_preferences`, erreur auto-simulée et corrigée) dans [TD-FLUTTER.md](./TD-FLUTTER.md).

## Aperçu rapide

Application e-commerce Flutter construite avec **GetX**, **http** et **shared_preferences** autour de l'API `https://fakestoreapi.com/products` :

- Liste des produits avec pull-to-refresh et gestion d'état (`ProductController`, `Obx`, `EcranErreur`)
- Écran de détail avec ajout au panier (`DetailScreen`, `Get.to`, `Get.snackbar`)
- Gestion des favoris et du panier persistants via `SharedPreferences` (`onInit()` + `ever()`)
- Bouton **Commander** qui vide le panier
- Permission `INTERNET` configurée dans `android/app/src/main/AndroidManifest.xml` pour la version release

## Commandes

```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --release
```
