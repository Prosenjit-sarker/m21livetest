import 'dart:convert';
import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../widgets/recipe_tile.dart';
import 'package:flutter/services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Recipe> recipes = [];

  @override
  void initState() {
    super.initState();
    loadRecipes();
  }

  Future<void> loadRecipes() async {
    final jsonData = await rootBundle.loadString('assets/recipes.json');
    final data = json.decode(jsonData);

    setState(() {
      recipes = (data['recipes'] as List)
          .map((e) => Recipe.fromJson(e))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Food Recipes"),
        backgroundColor: Colors.blue,
      ),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          return RecipeTile(recipe: recipes[index]);
        },
      ),
    );
  }
}
