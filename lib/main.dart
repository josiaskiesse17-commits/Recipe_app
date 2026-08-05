import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'models/recipe.dart';

import 'providers/theme_provider.dart';
import 'theme/app_theme.dart';

import 'screens/home_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/add_recipe_screen.dart';
import 'screens/settings_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: lightTheme,
      darkTheme: darkTheme,

      themeMode:
          themeProvider.isDark ? ThemeMode.dark : ThemeMode.light,

      initialRoute: "/",

      routes: {
        "/": (context) => const HomeScreen(),

        "/detail": (context) {
          final recipe =
              ModalRoute.of(context)!.settings.arguments as Recipe;

          return DetailScreen(recipe: recipe);
        },

        "/add": (context) => const AddRecipeScreen(),

        "/settings": (context) => const SettingsScreen(),
      },
    );
  }
}