import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/home/home_page.dart';
import 'theme/learnexpo_theme.dart';

class LearnExpoApp extends StatefulWidget {
  const LearnExpoApp({Key? key}) : super(key: key);

  @override
  State<LearnExpoApp> createState() => _LearnExpoAppState();
}

class _LearnExpoAppState extends State<LearnExpoApp> {
  ThemeMode _themeMode = ThemeMode.dark;
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = GoRouter(
      routes: <RouteBase>[
        GoRoute(
          path: '/',
          builder: (BuildContext context, GoRouterState state) => HomePage(
            onToggleTheme: _toggleTheme,
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark
          ? ThemeMode.light
          : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'LearnExpo',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: LearnExpoTheme.light(),
      darkTheme: LearnExpoTheme.dark(),
      routerConfig: _router,
    );
  }
}
