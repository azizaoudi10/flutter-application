# Boutique mobile Flutter

Application de démonstration d'une boutique de vêtements : catalogue, fiche produit, panier et paiement simulé. Il n'y a ni serveur ni paiement réel, et les pages Recherche et Profil sont des maquettes.

## Installation

Le projet date de 2021 et demande Flutter 2.x (Dart 2.12 à 2.19). Il ne s'installe pas tel quel avec Flutter 3.10 ou plus, qui embarque Dart 3.

```bash
flutter pub get
flutter test
flutter run
```

Les photos des produits viennent d'Unsplash : une connexion Internet est nécessaire.

## Organisation

- `assets/products.json` : catalogue
- `lib/models/cart.dart` : panier partagé entre les pages
- `lib/pages/` : écrans
- `test/cart_test.dart` : tests du panier

## Modifications par rapport à l'original

- « Add to Cart » ajoute réellement le produit, et le panier n'est plus prérempli
- la suppression d'un article, les totaux et l'annulation sont corrigés
- quitter la page de paiement annule le minuteur ; un paiement simulé vide le panier
- le test d'origine, qui visait une classe inexistante, est remplacé

## Reste à faire

Passer à Dart 3, mettre à jour les paquets et les fichiers Android (SDK 30, Gradle 6.7, JCenter), puis remplacer l'identifiant `com.example.day34` et la signature de debug avant toute publication.

## Crédits

Projet d'origine : « Flutter e-commerce Application Example » par [afgprogrammer](https://afgprogrammer.com), sous licence Apache 2.0 (voir `LICENSE`). Présentation d'origine : `docs/README-original.md`.
