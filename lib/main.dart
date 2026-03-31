// lib/main.dart
import 'package:flutter/material.dart';
import 'screens/calculator_screen.dart';
import 'screens/solver_screen.dart';
import 'screens/more_screen.dart';

final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.dark);

void main() {
  runApp(const SciCalcApp());
}

class SciCalcApp extends StatelessWidget {
  const SciCalcApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return MaterialApp(
          title: 'Advanced Calculator',
          debugShowCheckedModeBanner: false,
          themeMode: currentMode,

          // --- ROBUST LIGHT THEME ---
          theme: ThemeData(
            brightness: Brightness.light,
            scaffoldBackgroundColor: const Color(0xFFF3F4F7),
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF4B5EFC),
              surface: Colors.white,
              onSurface: Colors.black87, // Forces default text to black
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFFF3F4F7),
              elevation: 0,
              iconTheme: IconThemeData(color: Colors.black),
              titleTextStyle: TextStyle(
                color: Colors.black,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              backgroundColor: Color(0xFFF3F4F7),
              selectedItemColor: Color(0xFF4B5EFC),
              unselectedItemColor: Colors.black38,
            ),
            // Globally fixes all TextFields and Dropdowns for Light Mode
            inputDecorationTheme: InputDecorationTheme(
              labelStyle: const TextStyle(color: Colors.black54),
              hintStyle: const TextStyle(color: Colors.black38),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
            // Globally fixes all standard Text widgets
            textTheme: const TextTheme(
              bodyLarge: TextStyle(color: Colors.black87),
              bodyMedium: TextStyle(color: Colors.black87),
              titleMedium: TextStyle(color: Colors.black87),
            ),
          ),

          // --- ROBUST DARK THEME ---
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            scaffoldBackgroundColor: const Color(0xFF17171C),
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF4B5EFC),
              surface: Color(0xFF2E2F38),
              onSurface: Colors.white, // Forces default text to white
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF17171C),
              elevation: 0,
              iconTheme: IconThemeData(color: Colors.white),
              titleTextStyle: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              backgroundColor: Color(0xFF17171C),
              selectedItemColor: Color(0xFF4B5EFC),
              unselectedItemColor: Colors.white38,
            ),
            // Globally fixes all TextFields and Dropdowns for Dark Mode
            inputDecorationTheme: InputDecorationTheme(
              labelStyle: const TextStyle(color: Colors.white54),
              hintStyle: const TextStyle(color: Colors.white38),
              filled: true,
              fillColor: const Color(0xFF2E2F38),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
            // Globally fixes all standard Text widgets
            textTheme: const TextTheme(
              bodyLarge: TextStyle(color: Colors.white),
              bodyMedium: TextStyle(color: Colors.white),
              titleMedium: TextStyle(color: Colors.white),
            ),
          ),
          home: const MainNavigation(),
        );
      },
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const CalculatorScreen(),
    const SolverScreen(),
    const MoreScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    // THE FIX: We use Theme.of(context) so this screen automatically
    // rebuilds and updates the icon whenever the theme changes!
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Advanced Calculator'),
        centerTitle: true,
        actions: [
          IconButton(
            // The icon will now correctly swap between a sun and a moon
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              // Tell the global notifier to flip the theme
              themeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark;
            },
          ),
        ],
      ),
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: isDark ? Colors.white12 : Colors.black12,
              width: 1,
            ),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.calculate),
              label: 'Basic',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.functions),
              label: 'Solver',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.grid_view_rounded),
              label: 'More',
            ),
          ],
        ),
      ),
    );
  }
}
