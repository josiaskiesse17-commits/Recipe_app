import 'package:flutter/material.dart';
import '../models/recipe.dart';

class RecipeCard extends StatelessWidget {

  final Recipe recipe;
  final VoidCallback onTap;

  const RecipeCard({
    super.key,
    required this.recipe,
    required this.onTap,
  });


  @override
  Widget build(BuildContext context) {

    return Card(
      child: ListTile(
        title: Text(recipe.name),
        subtitle: Text(recipe.category),
        trailing: Text("${recipe.duration} min"),
        onTap: onTap,
      ),
    );
  }
}