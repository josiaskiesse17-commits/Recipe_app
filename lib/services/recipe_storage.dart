import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/recipe.dart';



class RecipeStorage {



  static Future<void> save(
      List<Recipe> recipes
      ) async {


    final prefs =
        await SharedPreferences.getInstance();



    final data =
        recipes.map((recipe) {


      return {

        "id": recipe.id,

        "name": recipe.name,

        "category": recipe.category,

        "description": recipe.description,

        "duration": recipe.duration,

      };


    }).toList();



    await prefs.setString(

      "recipes",

      jsonEncode(data),

    );


  }





  static Future<List<Recipe>> load()
  async {


    final prefs =
        await SharedPreferences.getInstance();



    final data =
        prefs.getString("recipes");



    if(data == null){

      return [];

    }



    final decoded =
        jsonDecode(data);



    return decoded.map<Recipe>((item){


      return Recipe(

        id: item["id"],

        name: item["name"],

        category: item["category"],

        description: item["description"],

        duration: item["duration"],

      );


    }).toList();



  }


}