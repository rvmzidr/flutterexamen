# Atlas Géographique 🌍

Application mobile Flutter pour explorer les pays du monde avec leurs informations géographiques détaillées.

## 📱 Description

Atlas Géographique est une application éducative qui permet aux utilisateurs de découvrir différents pays du monde avec leurs caractéristiques principales : capitale, population, superficie et langues officielles.

## ✨ Fonctionnalités

### Page d'accueil
- Image représentant un globe terrestre
- Message de bienvenue : "Découvrez les pays du monde"
- Bouton "Explorer" pour accéder à la liste des pays

### Liste des pays
- Affichage moderne avec des cartes blanches arrondies
- Drapeaux circulaires pour chaque pays
- Interface intuitive avec effet d'élévation
- Navigation fluide vers les détails de chaque pays

### Détails d'un pays
Chaque pays affiche :
- 🏴 Drapeau du pays
- 🏛️ Capitale
- 👥 Population (en millions d'habitants)
- 📏 Superficie (en km²)
- 🗣️ Langue(s) officielle(s)

### Menu de navigation (Drawer)
- **Accueil** : Retour à la page d'accueil
- **À propos** : Informations sur l'application
- **Quitter** : Fermeture de l'application avec confirmation

## 🗺️ Pays inclus

L'application contient actuellement 9 pays :

1. **Tunisie** 🇹🇳
   - Capitale : Tunis
   - Population : 12.4 millions
   - Superficie : 163,610 km²
   - Langue : Arabe

2. **France** 🇫🇷
   - Capitale : Paris
   - Population : 67.8 millions
   - Superficie : 643,801 km²
   - Langue : Français

3. **Allemagne** 🇩🇪
   - Capitale : Berlin
   - Population : 83.2 millions
   - Superficie : 357,022 km²
   - Langue : Allemand

4. **Espagne** 🇪🇸
   - Capitale : Madrid
   - Population : 47.4 millions
   - Superficie : 505,990 km²
   - Langue : Espagnol

5. **Italie** 🇮🇹
   - Capitale : Rome
   - Population : 59.1 millions
   - Superficie : 301,340 km²
   - Langue : Italien

6. **Canada** 🇨🇦
   - Capitale : Ottawa
   - Population : 38.9 millions
   - Superficie : 9,984,670 km²
   - Langues : Anglais, Français

7. **Brésil** 🇧🇷
   - Capitale : Brasília
   - Population : 215.3 millions
   - Superficie : 8,515,767 km²
   - Langue : Portugais

8. **Australie** 🇦🇺
   - Capitale : Canberra
   - Population : 26.1 millions
   - Superficie : 7,692,024 km²
   - Langue : Anglais

9. **Afrique du Sud** 🇿🇦
   - Capitale : Pretoria
   - Population : 60.1 millions
   - Superficie : 1,221,037 km²
   - Langues : Anglais, Afrikaans, Zoulou

## 🏗️ Architecture du projet

```
lib/
├── main.dart                    # Point d'entrée de l'application
├── welcome_page.dart            # Page d'accueil avec bouton Explorer
├── countries_page.dart          # Liste des pays avec style moderne
├── country_detail_page.dart     # Détails d'un pays spécifique
├── about_page.dart              # Page À propos
├── models/
│   └── country.dart             # Modèle de données pour un pays
├── services/
│   └── country_service.dart     # Service pour charger les données JSON
└── assets/
    ├── images/                  # Images des drapeaux et globe
    │   ├── globe.png
    │   ├── Tunisia_Big.png
    │   ├── france.png
    │   ├── allemagne.png
    │   ├── espagne.png
    │   ├── italie.png
    │   ├── canada.png
    │   ├── bresil.png
    │   ├── australie.png
    │   └── southafrica.png
    └── data/
        └── pays_info.json       # Données des pays au format JSON
```

## 🎨 Design

### Style moderne
- **AppBar** : Fond blanc avec titre centré
- **Cartes** : Arrondies avec élévation subtile
- **Drapeaux** : Affichage circulaire élégant
- **Couleurs** : Palette harmonieuse avec bleu comme couleur principale
- **Espacement** : Marges et padding optimisés pour une lecture confortable

### Responsive
- Interface adaptée aux différentes tailles d'écran
- Navigation fluide entre les pages
- Gestion des erreurs de chargement d'images

## 🚀 Installation et lancement

### Prérequis
- Flutter SDK (version 3.9.2 ou supérieure)
- Dart SDK
- Un éditeur de code (VS Code, Android Studio, etc.)

### Installation

1. **Cloner ou télécharger le projet**
   ```bash
   cd atlas_geo_Dridi\ Ramzi
   ```

2. **Copier les images**
   
   Assurez-vous que toutes les images PNG sont dans le dossier :
   ```
   lib/assets/images/
   ```

3. **Installer les dépendances**
   ```bash
   flutter pub get
   ```

### Lancement de l'application

#### Sur Chrome (Web)
```bash
flutter run -d chrome
```

#### Sur Windows
```bash
flutter run -d windows
```

#### Sur un appareil mobile
```bash
flutter devices              # Liste les appareils disponibles
flutter run                  # Lance sur l'appareil par défaut
```

### Commandes utiles pendant l'exécution

Dans le terminal où l'application tourne :
- `r` : Hot reload (recharge rapide)
- `R` : Hot restart (redémarrage complet)
- `q` : Quitter l'application

## 📦 Dépendances

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^5.0.0
```

## 📄 Format des données

Les informations des pays sont stockées dans `lib/assets/data/pays_info.json` :

```json
[
  {
    "name": "Tunisie",
    "capital": "Tunis",
    "population": "12.4",
    "area": "163610",
    "language": "Arabe",
    "flagAsset": "lib/assets/images/Tunisia_Big.png"
  }
]
```

## 🔧 Ajouter un nouveau pays

1. Ajoutez l'image du drapeau dans `lib/assets/images/`
2. Ajoutez les informations du pays dans `lib/assets/data/pays_info.json`
3. Relancez l'application

Exemple :
```json
{
  "name": "Japon",
  "capital": "Tokyo",
  "population": "125.8",
  "area": "377975",
  "language": "Japonais",
  "flagAsset": "lib/assets/images/japon.png"
}
```

## 🐛 Résolution des problèmes

### Les images ne s'affichent pas
- Vérifiez que les fichiers PNG existent dans `lib/assets/images/`
- Vérifiez que `pubspec.yaml` contient la configuration des assets
- Exécutez `flutter clean` puis `flutter pub get`

### Erreur de build
```bash
flutter clean
flutter pub get
flutter run
```

### Hot reload ne fonctionne pas
- Utilisez `R` (Hot restart) au lieu de `r`
- Redémarrez complètement l'application

## 👨‍💻 Développeur

**Dridi Ramzi**

## 🛠️ Technologies utilisées

- **Framework** : Flutter
- **Langage** : Dart
- **Design** : Material Design 3
- **Architecture** : MVC (Model-View-Controller)
- **Gestion des données** : JSON local

## 📝 License

Projet éducatif - Examen Flutter

## 🎯 Objectifs pédagogiques

Ce projet démontre la maîtrise de :
- ✅ Navigation entre plusieurs pages (Navigator)
- ✅ Gestion de l'état avec StatefulWidget
- ✅ Chargement de données depuis JSON
- ✅ Affichage d'images locales
- ✅ Création d'interfaces utilisateur modernes
- ✅ Utilisation de ListView et Card
- ✅ Implémentation d'un Drawer
- ✅ Gestion des routes nommées
- ✅ Passage de paramètres entre pages
- ✅ Gestion des erreurs (errorBuilder)

## 📱 Captures d'écran

### Page d'accueil
- Globe terrestre
- Message de bienvenue
- Bouton Explorer

### Liste des pays
- Cartes blanches modernes
- Drapeaux circulaires
- Menu latéral (Drawer)

### Détails du pays
- Grand drapeau
- Informations complètes
- Bouton retour

---

**Version** : 1.0.0  
**Date** : Novembre 2025  
**Framework** : Flutter 3.9.2
