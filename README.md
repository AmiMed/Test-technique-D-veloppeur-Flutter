# Le Revenu — Home mobile (test technique Flutter)

Implémentation de la page d'accueil du site [lerevenu.com](https://www.lerevenu.com) en Flutter.

## Lancer le projet

```bash
flutter pub get
flutter run
```

## Architecture
lib/
├── main.dart                          # Point d'entrée, thème global, écran de démarrage = RootShell
├── core/
│   ├── theme/                         # AppColors, AppTheme — source unique de vérité visuelle
│   └── constants/                     # AppSpacing, AppRadius — grille d'espacement
├── data/
│   ├── models/                        # Article (avec imagePath), Category, StockIndex (immutables)
│   └── mock/                          # MockData — seul point à remplacer par un vrai repository/API
└── features/
├── navigation/
│   └── root_shell.dart        
├── screens/
├── screens/
│   ├── home/                      # HomeScreen : orchestration des slivers, état UI (panels, filtres)
│   ├── bourse/                    # BourseScreen
│   ├── placements/                # PlacementsScreen
│   ├── boutique/                  # BoutiqueScreen
│   └── contact/                   # ContactScreen
└── widgets/
├── common/                    # Widgets génériques réutilisés sur plusieurs écrans
│   ├── section_header.dart
│   ├── app_bottom_nav_bar.dart
│   └── coming_soon_placeholder.dart   # État "à venir" partagé par les 4 écrans secondaires
└── home/                      # Widgets spécifiques à la home, réutilisables et autonomes
├── article_list_tile.dart
├── category_chips_row.dart
├── hero_article_card.dart         # Carrousel hero (PageView auto-swipe)
├── stock_ticker_bar.dart
├── thematic_section_block.dart
├── video_carousel.dart
├── newsletter_banner.dart
├── slide_in_panel.dart
├── new_article_panel_content.dart
├── market_detail_content.dart
└── all_articles_modal.dart

Architecture en 3 couches (`core` / `data` / `features`), organisée
par écran sous `features/screens/`. `RootShell` est le point d'entrée
de la navigation : il ne contient aucune logique métier, seulement la
bascule entre les 5 écrans racine.

## Navigation inférieure

`RootShell` utilise un `IndexedStack` plutôt qu'un `Navigator.push` pour
basculer entre les 5 onglets (Accueil, Bourse, Placements, Boutique,
Contact) :

```dart
IndexedStack(
  index: _currentIndex,
  children: const [HomeScreen(), BourseScreen(), PlacementsScreen(), BoutiqueScreen(), ContactScreen()],
)
```

**Pourquoi `IndexedStack` plutôt qu'une navigation classique** : les 5
écrans restent montés en mémoire (juste cachés), donc le scroll, les
filtres sélectionnés sur la home, etc. sont conservés quand on revient
sur un onglet — comportement standard attendu d'une bottom nav.

**Limite connue et assumée** : les 5 écrans sont construits dès le
lancement de l'app, même les onglets jamais visités. Sans impact ici
(données statiques, aucun appel réseau), mais dans une vraie app avec
appels API par écran, une construction paresseuse (lazy) serait
préférable — non implémentée volontairement pour ne pas complexifier
une solution que le contexte (fake data) ne justifie pas.

`BourseScreen`, `PlacementsScreen`, `BoutiqueScreen`, `ContactScreen`
sont volontairement de simples écrans "à venir" (`ComingSoonPlaceholder`
partagé) : le périmètre de l'énoncé porte sur la page d'accueil, ces
écrans ne servent qu'à démontrer que la navigation inférieure fonctionne
réellement (changement d'écran, pas juste un `setState` cosmétique).

## Choix techniques justifiés par les critères

**Qualité du code**
- Modèles `@immutable`, `const` constructors partout où possible.
- Pas de "magic numbers" : tout l'espacement passe par `AppSpacing`/`AppRadius`.
- Les modals et panels exposent une méthode statique `.show(context)`
  (ex: `AllArticlesModal.show`), isolant la logique d'animation et de
  SnackBar du widget parent.

**Organisation du projet**
- Séparation stricte data / features : la couche UI ne connaît que des modèles.
- Un dossier par écran sous `screens/` — ajouter un écran ne touche à
  rien d'existant.
- `MockData` fournit des `imagePath` locaux pour simuler le comportement
  d'une API qui retournerait des URLs d'images.

**Réutilisabilité des composants**
- `ArticleListTile`, `SectionHeader`, `CategoryChipsRow` prennent leurs
  données en paramètres et exposent des callbacks, sans état interne ni
  accès direct à `MockData`.
- `AppBottomNavBar` est partagé par `RootShell`, indépendant de tout écran.
- `ComingSoonPlaceholder` évite 4 copier-collers pour les écrans secondaires.

**Propreté de l'architecture**
- Aucune logique métier dans les widgets de présentation.
- État minimal et localisé : `RootShell` gère l'onglet actif,
  `HomeScreen` gère ses propres filtres/panels — chaque écran n'est
  responsable que de son propre état.

**Performances**
- `CustomScrollView` + `SliverList.separated` : lazy loading natif de la
  liste d'articles.
- `ListView.builder`/`separated` pour les listes horizontales (ticker, chips).
- Widgets enfants `const` pour limiter les rebuilds inutiles.
- `ValueKey` sur les tuiles d'article pour préserver leur identité lors du filtrage.
- Splash Screen : `SingleTickerProviderStateMixin` combinant
  `FadeTransition` et `ScaleTransition`, transition vers `RootShell` via
  `PageRouteBuilder` pour un fondu fluide.

**Sens du détail / UX**
- Splash Screen animé au démarrage.
- Hiérarchie visuelle claire : ticker boursier → article héro → rubriques → liste.
- `RefreshIndicator` pour le pull-to-refresh.
- Badge cadenas sur les articles premium.
- Timestamps relatifs calculés à l'affichage.
- Sélection de rubrique togglable (retap = désélection).
- Navigation inférieure fonctionnelle sur 5 onglets avec état préservé par onglet.
