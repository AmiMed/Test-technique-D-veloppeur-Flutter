# Le Revenu — Home mobile (test technique Flutter)

Implémentation de la page d'accueil du site [lerevenu.com](https://www.lerevenu.com) en Flutter.

## Lancer le projet

```bash
flutter pub get
flutter run
```

## Architecture

```
lib/
├── main.dart                      # Point d'entrée, thème global
├── assets/
│   └── images/                    # Images locales (logo, thumbnails) en .webp
├── core/
│   ├── theme/                     # AppColors, AppTheme — source unique de vérité visuelle
│   └── constants/                 # AppSpacing, AppRadius — grille d'espacement
├── data/
│   ├── models/                    # Article (avec imagePath), Category, StockIndex (immutables)
│   └── mock/                      # MockData — seul point à remplacer par un vrai repository/API
└── presentation/
    ├── screens/home/              # HomeScreen : orchestration des slivers, gestion de l'état UI (panels, nav)
    └── widgets/
        ├── common/                # Widgets génériques (SectionHeader...)
        └── home/                  # Widgets spécifiques à la home, réutilisables et autonomes
            ├── article_list_tile.dart       # Tuile texte + thumbnail
            ├── category_chips_row.dart      # Filtres horizontaux
            ├── hero_article_card.dart       # Carrousel hero (PageView auto-swipe)
            ├── stock_ticker_bar.dart        # Ticker boursier (Auto-scroll + voir plus)
            ├── thematic_section_block.dart  # Bloc éditorial (Image + titres empilés)
            ├── video_carousel.dart          # Section "Le Revenu TV"
            ├── newsletter_banner.dart       # Bannière d'inscription (Gradient)
            ├── slide_in_panel.dart          # Composant de panel latéral générique
            ├── new_article_panel_content.dart # Contenu promo (Bitcoin)
            ├── market_detail_content.dart   # Modal "Marchés boursiers"
            └── all_articles_modal.dart      # Modal "Tous les articles" avec filtres
```

Architecture en 3 couches (`core` / `data` / `presentation`) plutôt qu'un
découpage par fonctionnalité, adapté à la taille d'un test technique tout
en restant scalable : ajouter un écran "Bourse" ou "Détail article" ne
nécessite de toucher qu'à `presentation/screens`, en réutilisant les
widgets et modèles existants.

## Choix techniques justifiés par les critères

**Qualité du code**
- Modèles @immutable, const constructors partout où possible.
- Pas de "magic numbers" : tout l'espacement passe par AppSpacing/AppRadius.
- Les modals et panels sont extraits dans des composants dédiés exposant une méthode statique .show(context) (ex: AllArticlesModal.show). Cela garde HomeScreen propre et isole la logique d'animation et de SnackBar du widget parent.

**Organisation du projet**
- Séparation stricte data / presentation : la couche UI ne connaît que des modèles.
- MockData fournit des imagePath locaux pour simuler le comportement d'une API qui retournerait des URLs d'images.

**Réutilisabilité des composants**
- `ArticleListTile`, `SectionHeader`, `CategoryChipsRow` sont conçus sans
  dépendance à l'écran Home : ils prennent leurs données en paramètres et
  exposent des callbacks, sans état interne ni accès direct aux données.
- `AppBottomNavBar` est prêt à être partagé par tous les écrans racine.

**Propreté de l'architecture**
- Aucune logique métier dans les widgets de présentation.
- État minimal et localisé (`StatefulWidget` uniquement pour l'état d'UI :
  rubrique sélectionnée, onglet actif), prêt à être extrait vers un
  state manager (Riverpod/Bloc) sans réécrire les widgets.

**Performances**
- `CustomScrollView` + `SliverList.separated` : lazy loading natif de la
  liste d'articles au lieu d'une `Column` qui construirait tout d'un coup.
- `ListView.builder`/`separated` pour les listes horizontales (ticker,
  chips) — même logique de virtualisation.
- Widgets enfants `const` pour limiter les rebuilds inutiles lors des
  `setState` de l'écran parent (ex: sélection de rubrique).
- `ValueKey` sur les tuiles d'article pour préserver l'identité des
  widgets lors du filtrage par rubrique.
  
  - Splash Screen native : Utilisation de SingleTickerProviderStateMixin pour combiner un FadeTransition (opacité) et un ScaleTransition (effet de rebond léger), le tout géré par un AnimationController. Transition vers la HomeScreen via PageRouteBuilder pour un fondu fluide sans à-coups.

**Sens du détail / UX**
- Splash Screen : Premier contact avec l'utilisateur. Un logo animé donne immédiatement une impression de premium et de fluidité avant même le chargement des données.
- Hiérarchie visuelle claire : ticker boursier (contexte marché) → article
  héro en pleine largeur (actualité principale) → rubriques → liste.
- `RefreshIndicator` pour le pull-to-refresh, geste standard sur une home
  éditoriale.
- Badge cadenas sur les articles premium, cohérent avec le modèle
  économique du site (abonnement).
- Timestamps relatifs ("Il y a 2h") calculés à l'affichage plutôt que
  stockés, toujours à jour.
- Sélection de rubrique togglable (retap = désélection) pour revenir
  facilement à la vue complète.
