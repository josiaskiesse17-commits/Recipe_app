import 'package:flutter/material.dart';

import '../models/recipe.dart';
import '../services/recipe_storage.dart';

import '../widgets/recipe_card.dart';
import '../widgets/search_box.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Recipe> recipes = [];

  String query = "";

  @override
  void initState() {
    super.initState();
    loadRecipes();
  }

  Future<void> loadRecipes() async {
    final savedRecipes = await RecipeStorage.load();

    setState(() {
      recipes = savedRecipes;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filtered = recipes.where((recipe) {
      return recipe.name
          .toLowerCase()
          .contains(query.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("TasteBook"),

        actions: [
          IconButton(
            icon: const Icon(Icons.settings),

            onPressed: () {
              Navigator.pushNamed(
                context,
                "/settings",
              );
            },
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),

        onPressed: () async {
          await Navigator.pushNamed(
            context,
            "/add",
          );

          loadRecipes();
        },
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            SearchBox(
              onChanged: (value) {
                setState(() {
                  query = value;
                });
              },
            ),

            const SizedBox(height: 16),

            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth > 600) {
                    return GridView.builder(
                      itemCount: filtered.length,

                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 2.2,
                      ),

                      itemBuilder: (context, index) {
                        final recipe = filtered[index];

                        return RecipeCard(
                          recipe: recipe,

                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              "/detail",
                              arguments: recipe,
                            );
                          },
                        );
                      },
                    );
                  }

                  return ListView.builder(
                    itemCount: filtered.length,

                    itemBuilder: (context, index) {
                      final recipe = filtered[index];

                      return RecipeCard(
                        recipe: recipe,

                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            "/detail",
                            arguments: recipe,
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}