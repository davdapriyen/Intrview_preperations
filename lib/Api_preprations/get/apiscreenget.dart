import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'apimodelget.dart';
import 'details.dart';

class Apiscreen extends StatefulWidget {
  const Apiscreen({super.key});

  @override
  State<Apiscreen> createState() => _ApiscreenState();
}

// ... (fetchRecipes() function remains the same)
class _ApiscreenState extends State<Apiscreen> {
  Future<RecipeModel> fetchRecipes() async {
    final response = await http.get(Uri.parse("https://dummyjson.com/recipes"));

    if (response.statusCode == 200) {
      return RecipeModel.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    } else {
      throw Exception("Failed to load recipes. Status code: ${response.statusCode}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe List'),
        backgroundColor: Colors.blueAccent,
      ),
      body: FutureBuilder<RecipeModel>(
        future: fetchRecipes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          final recipes = snapshot.data?.recipes;

          if (recipes == null || recipes.isEmpty) {
            return const Center(child: Text('No recipes found.'));
          }

          return ListView.builder(
            itemCount: recipes.length,
            itemBuilder: (BuildContext context, int index) {
              final recipeItem = recipes[index];

              // --- Implementation of Tap to Details ---
              return Card(
                elevation: 2.0,
                margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                // **Wrap the Card's content in InkWell**
                child: InkWell(
                  // **The onTap function handles the navigation**
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        // Pass the entire Recipe object to the new screen
                        builder: (context) => RecipeDetailScreen(recipe: recipeItem),
                      ),
                    );
                  },
                  child: ListTile(
                    title: Text(
                      recipeItem.name ?? 'Unknown Recipe',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Difficulty: ${recipeItem.difficulty ?? 'N/A'}'),
                        Text('Cuisine: ${recipeItem.cuisine ?? 'N/A'}'),
                      ],
                    ),
                    leading: (recipeItem.image != null && Uri.tryParse(recipeItem.image!)?.isAbsolute == true)
                        ? ClipRRect(
                      borderRadius: BorderRadius.circular(8.0),
                      child: Image.network(
                        recipeItem.image!,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      ),
                    )
                        : const Icon(Icons.fastfood, size: 60, color: Colors.orange),
                    trailing: recipeItem.rating != null
                        ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(recipeItem.rating!.toStringAsFixed(1)),
                        const Icon(Icons.star, color: Colors.amber, size: 16),
                      ],
                    )
                        : null,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}