# Assignment 3 – Navigation and State

This builds on my Assignment 2 app (theme toggle, Poppins font and the
Registration form). It is now a multi-screen app with a Home screen, a
shared drawer, a Menu with tabs, a detail screen, a confirmation dialog and
a **Favourites** feature shared across screens.

## Navigation map

```
HomeScreen  (root, drawer, theme toggle)
 ├── MenuScreen  (drawer, 3 tabs)
 │    ├── Tab "All"         ── tap dish ──► FoodDetailScreen(item)
 │    ├── Tab "Favourites"  ── tap dish ──► FoodDetailScreen(item)
 │    │                                       └── Delete ► AlertDialog "Delete this item?"
 │    │                                             └── pop(true) back to the list → dish removed
 │    └── Tab "Summary"
 ├── RegistrationScreen (A2 form, drawer)
 └── AboutScreen        (drawer)

AppDrawer (on every top-level screen):
Home · Menu · Favourites (opens Menu on the Favourites tab) · Registration (A2) · About
```

All main-flow navigation uses `Navigator.push` with `MaterialPageRoute` and
`Navigator.pop`. **No named routes are used.**

| Requirement | Where |
|---|---|
| Stack navigation (push / pop) | `screens/home_screen.dart`, `widgets/app_drawer.dart`, `widgets/food_list.dart` |
| Drawer widget `AppDrawer` with `DrawerHeader` + 5 `ListTile`s | `widgets/app_drawer.dart` |
| Tabs: `DefaultTabController`, `TabBar`, `TabBarView` (3 tabs) | `screens/menu_screen.dart` |
| Passing data forward through the constructor | `FoodDetailScreen(item: item)` |
| Returning a result with `await` | `await Navigator.push<bool>(...)` in `food_list.dart`; `AlertDialog` in `food_detail_screen.dart` |
| Badge / counter | `widgets/favourites_badge.dart` |

## Screenshots

| Drawer | Tabs | Detail screen | Dialog |
|---|---|---|---|
| ![drawer](screenshots/drawer.png) | ![tabs](screenshots/tabs.png) | ![detail](screenshots/detail.png) | ![dialog](screenshots/dialog.png) |

## Shared state: version 1 vs version 2

Git tags:

- `a3-lifted-state` – version 1
- `a3-changenotifier` – version 2

### Version 1 – lifted state (`a3-lifted-state`)

`MenuScreen` is a `StatefulWidget` that owns the list of dishes and the set
of favourite ids. It passes the data **down** to the tab lists and the detail
screen, and receives changes **up** through callbacks (`onToggleFavourite`,
`onDelete`) that call `setState`.

Problems:

- Widgets in the middle had to forward data and callbacks they did not use.
- The detail screen is a separate route, so it does not rebuild when the
  parent calls `setState`. It needed its own local copy of `isFavourite`,
  which can get out of sync.
- The data lived inside `MenuScreen`, so Home and the drawer could not show
  the favourites count, and the favourites were lost when leaving the Menu.

### Version 2 – ChangeNotifier (`a3-changenotifier`)

- The data moved into `MenuStore extends ChangeNotifier`
  (`state/menu_store.dart`). It changes only through its methods
  (`toggleFavourite`, `remove`), and each one calls `notifyListeners()`.
- One store is created in `main()` and placed above `MaterialApp` with a
  small `InheritedWidget` (`MenuScope`), so every route can reach it with
  `MenuScope.of(context)`.
- Screens rebuild with `ListenableBuilder(listenable: store, ...)`.
- `MenuScreen` became a `StatelessWidget`; no callbacks go through the layers.
  `FoodDetailScreen` only receives the `item`.
- The favourites badge updates immediately everywhere (Home, the Menu app bar,
  the Favourites tab, the detail screen and the drawer header), and the
  favourites are kept when moving between screens.

**Why:** both screens read the same model, so there is one source of truth,
less code passing callbacks around, and no copies that get out of sync.

### State rules followed

- State changes only inside `setState` (v1) or the model's methods followed
  by `notifyListeners()` (v2).
- UI-only values are **not** in the shared model: the selected tab
  (`initialTab`), the dialog, the snackbar and the theme mode stay in widgets.
  The model only holds the dishes and the favourites.
