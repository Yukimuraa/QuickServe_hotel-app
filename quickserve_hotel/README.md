# QuickServe Hotel

A Flutter app where hotel guests can order food from their room.

## Project Structure
```
lib/
  models/            # Data models (e.g., MenuItemModel)
  services/          # API/data providers (e.g., MenuService)
  views/             # Screens/pages (Material & Cupertino)
  widgets/           # Reusable UI components (e.g., PrimaryButton)
  main.dart          # App entry & route wiring
```

Organized for clarity and scalability. `models` keep data pure, `services` handle fetching, `views` are screens, `widgets` are shared UI.

## First Activity Hands-On Tasks
- Stateless Hello: `views/hello_stateless.dart`
- Stateful Hello + Counter: `views/hello_stateful.dart`
- Reusable Button used in multiple screens: `widgets/primary_button.dart`
- Material and Cupertino versions: `views/home_material.dart`, `views/home_cupertino.dart`
- Two pages with BottomNavigationBar: `home_material.dart` + `orders_page.dart`
- Third-party package: `flutter_staggered_grid_view` used for a Masonry grid
- Project documented here in README

## Widget Tree (Material Home)
```
MaterialApp
  └─ HomeMaterialScreen (Stateful)
      ├─ AppBar
      ├─ Drawer
      ├─ body: Indexed by BottomNavigationBar
      │   ├─ Page[0]: FutureBuilder<List<MenuItemModel>>
      │   │   └─ Padding
      │   │       └─ MasonryGridView
      │   │           └─ Card → Column → PrimaryButton
      │   └─ Page[1]: OrdersPage
      └─ BottomNavigationBar
```

## Run
```bash
flutter run
```

## Research
- See `docs/second_research.md` for answers to layout research questions.
