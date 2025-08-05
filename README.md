# Burkinabe Food Recognition Mobile App

Une application mobile pour identifier les plats burkinabè et fournir des analyses nutritionnelles.

## Caractéristiques

- Interface en français avec texte large pour une meilleure lisibilité
- Capture de photos de plats via l'appareil photo
- Reconnaissance des plats burkinabè (ex: tô, riz gras)
- Analyse nutritionnelle (calories, protéines, lipides, glucides)
- Historique des analyses
- Interface adaptée aux utilisateurs avec un faible niveau d'alphabétisation

## Configuration Requise

- Flutter SDK (dernière version stable)
- Android Studio / VS Code avec les extensions Flutter
- Un appareil Android ou iOS pour le test

## Installation

1. Clonez le dépôt :
```bash
git clone [url-du-repo]
```

2. Accédez au répertoire du projet :
```bash
cd dumunia1
```

3. Installez les dépendances :
```bash
flutter pub get
```

4. Lancez l'application :
```bash
flutter run
```

## Structure du Projet

```
lib/
  ├── models/
  │   └── dish.dart
  ├── screens/
  │   ├── home_screen.dart
  │   ├── camera_screen.dart
  │   └── results_screen.dart
  ├── widgets/
  │   ├── custom_button.dart
  │   └── nutrition_card.dart
  └── main.dart
```

## Contribution

Les contributions sont les bienvenues ! N'hésitez pas à ouvrir une issue ou à soumettre une pull request.

## Licence

Ce projet est sous licence MIT. Voir le fichier LICENSE pour plus de détails.
