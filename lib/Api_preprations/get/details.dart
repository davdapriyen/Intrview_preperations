// recipe_detail_screen.dart
import 'package:flutter/material.dart';
import 'apimodelget.dart';

class RecipeDetailScreen extends StatelessWidget {
  final Recipe recipe;

  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.name ?? 'Recipe Details'),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Image ---
            if (recipe.image != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12.0),
                child: Image.network(
                  recipe.image!,
                  height: 250,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(height: 16.0),

            // --- Basic Info ---
            Text(
              recipe.name ?? 'Unknown Name',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            _buildInfoRow(Icons.timer, 'Prep Time:', '${recipe.prepTimeMinutes ?? 'N/A'} min'),
            _buildInfoRow(Icons.access_time, 'Cook Time:', '${recipe.cookTimeMinutes ?? 'N/A'} min'),
            _buildInfoRow(Icons.restaurant, 'Servings:', recipe.servings.toString()),
            _buildInfoRow(Icons.star, 'Rating:', recipe.rating?.toStringAsFixed(1) ?? 'N/A'),
            const SizedBox(height: 20.0),

            // --- Ingredients ---
            Text(
              'Ingredients',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const Divider(),
            if (recipe.ingredients != null)
              ...recipe.ingredients!.map((item) => Padding(
                padding: const EdgeInsets.only(left: 8.0, bottom: 4.0),
                child: Text('• $item'),
              )).toList()
            else
              const Text('No ingredients listed.'),
            const SizedBox(height: 20.0),

            // --- Instructions ---
            Text(
              'Instructions',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const Divider(),
            if (recipe.instructions != null)
              ...recipe.instructions!.asMap().entries.map((entry) => Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Text('${entry.key + 1}. ${entry.value}'),
              )).toList()
            else
              const Text('No instructions provided.'),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.grey[700]),
          const SizedBox(width: 8),
          Text(
            '$label ',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(value),
        ],
      ),
    );
  }
}