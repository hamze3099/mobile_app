// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'services/app_state.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/main_navigation.dart';
import 'screens/about_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const WayfinderApp());
}

class WayfinderApp extends StatefulWidget {
  const WayfinderApp({super.key});

  @override
  State<WayfinderApp> createState() => _WayfinderAppState();
}

class _WayfinderAppState extends State<WayfinderApp> {
  final AppState _appState = AppState();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _appState,
      builder: (context, _) {
        return MaterialApp(
          title: 'Wayfinder - Smart Travel Planner',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: _appState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: SplashScreen(appState: _appState),
          routes: {
            '/splash': (context) => SplashScreen(appState: _appState),
            '/login': (context) => LoginScreen(appState: _appState),
            '/signup': (context) => SignUpScreen(appState: _appState),
            '/main': (context) => MainNavigation(appState: _appState),
            '/about': (context) => const AboutScreen(),
          },
        );
      },
    );
  }
}
