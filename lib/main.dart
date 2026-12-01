import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const RunMyApp());
}

class RunMyApp extends StatefulWidget {
  const RunMyApp({super.key});

  @override
  State<RunMyApp> createState() => _RunMyAppState();
}

class _RunMyAppState extends State<RunMyApp> {
  // Variable to manage the current theme mode
  ThemeMode _themeMode = ThemeMode.system;

  static const _prefsKey = 'themeMode';

  @override
  void initState() {
    super.initState();
    _loadThemeMode();
  }

  // Special Feature 2: Theme Persistence with SharedPreferences.
  // Loads the previously saved ThemeMode (if any) when the app starts.
  Future<void> _loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_prefsKey);
    if (saved == null) return;
    setState(() {
      _themeMode = ThemeMode.values.firstWhere(
        (mode) => mode.name == saved,
        orElse: () => ThemeMode.system,
      );
    });
  }

  // Method to toggle the theme. Persists the choice so it survives restarts.
  Future<void> changeTheme(ThemeMode themeMode) async {
    setState(() {
      _themeMode = themeMode;
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefsKey, themeMode.name);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Status Card Demo',

      // Special Feature 1: Material 3 seed ColorScheme.
      // A full, accessible palette is generated from one seed color instead
      // of hand-picking every shade.
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueGrey,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueGrey,
          brightness: Brightness.dark,
        ),
      ),

      themeMode: _themeMode, // Connects the state to the app

      home: StatusCardScreen(
        themeMode: _themeMode,
        onChangeTheme: changeTheme,
      ),
    );
  }
}

class StatusCardScreen extends StatelessWidget {
  const StatusCardScreen({
    super.key,
    required this.themeMode,
    required this.onChangeTheme,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onChangeTheme;

  @override
  Widget build(BuildContext context) {
    // Derived from the *resolved* brightness rather than _themeMode directly,
    // so ThemeMode.system still reports the correct light/dark state.
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Status Card Demo'),
      ),
      // Special Feature 4: App-wide AnimatedTheme transition.
      // Every color pulled from Theme.of(context) below (not just the badge)
      // cross-fades smoothly instead of snapping instantly.
      body: AnimatedTheme(
        data: Theme.of(context),
        duration: const Duration(milliseconds: 400),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // PART 1: Avatar + Text
              CircleAvatar(
                radius: 45,
                backgroundColor: Theme.of(context).colorScheme.primary,
                child: Icon(
                  Icons.person,
                  size: 42,
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Flutter Theme Lab',
                // No explicit color -> inherits from the current theme.
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              // PART 1 + PART 2 (Tasks 1, 3 & 4): Status Badge Container
              AnimatedContainer(
                duration: const Duration(milliseconds: 400), // Task 3
                constraints: const BoxConstraints(minWidth: 220),
                height: 64,
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: isDark ? Colors.teal : Colors.amber, // Task 1
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Task 4: Dynamic icon based on theme brightness
                    Icon(
                      isDark ? Icons.check_circle : Icons.circle_outlined,
                      size: 16,
                      color: Colors.black87,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Status: Online',
                      style: TextStyle(fontSize: 16, color: Colors.black),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              const Text('Choose the Theme:', style: TextStyle(fontSize: 16)),

              const SizedBox(height: 10),

              // PART 2 (Task 2): Switch replaces the two toggle buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.light_mode),
                  Switch(
                    value: isDark,
                    onChanged: (value) {
                      onChangeTheme(value ? ThemeMode.dark : ThemeMode.light);
                    },
                  ),
                  const Icon(Icons.dark_mode),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
