# In-Class Activity 02: Creating Themes in Flutter

Preston Paris · Mobile App Development (MW)

A single-screen "status card" app that switches between light and dark themes.

## Part 1
- Light and dark `ThemeData`, connected to `MaterialApp` through `themeMode`
- Centered avatar (radius 45), "Flutter Theme Lab" title (20pt bold), and a rounded status badge (amber in light mode, teal in dark mode)
- Theme toggle wired to `setState` in `_RunMyAppState`. The state lives at the top of the tree and reaches the screen through a callback.

## Part 2 (all 4 tasks)
1. `AnimatedContainer` status badge
2. A `Switch` replaces the two buttons
3. 400 ms animation duration
4. Dynamic icon: `circle_outlined` in light mode, `check_circle` in dark mode

## Special Features (undergrad: 1 required, plus 2 for extra credit)
- **Feature 1:** Material 3 `ColorScheme.fromSeed`
- **Feature 2:** The chosen theme persists across launches with `shared_preferences`
- **Feature 4:** App-wide `AnimatedTheme` cross-fade

## Run
```
flutter pub get
flutter run
```
