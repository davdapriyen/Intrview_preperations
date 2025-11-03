// recipemodel.dart (or apimodelget.dart, as referenced in your screen)

class RecipeModel {
  final List<Recipe>? recipes;
  final int? total;
  final int? skip;
  final int? limit;

  RecipeModel({this.recipes, this.total, this.skip, this.limit});

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    return RecipeModel(
      recipes: (json['recipes'] as List<dynamic>?)
          ?.map((v) => Recipe.fromJson(v as Map<String, dynamic>))
          .toList(),
      total: json['total'] as int?,
      skip: json['skip'] as int?,
      limit: json['limit'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (recipes != null) {
      data['recipes'] = recipes!.map((v) => v.toJson()).toList();
    }
    data['total'] = total;
    data['skip'] = skip;
    data['limit'] = limit;
    return data;
  }
}

class Recipe {
  final int? id;
  final String? name;
  final List<String>? ingredients;
  final List<String>? instructions;
  final int? prepTimeMinutes;
  final int? cookTimeMinutes;
  final int? servings;
  final String? difficulty;
  final String? cuisine;
  final double? caloriesPerServing;
  final List<String>? tags;
  final int? userId;
  final String? image;
  final double? rating;
  final int? reviewCount;
  final List<String>? mealType;

  Recipe({
    this.id,
    this.name,
    this.ingredients,
    this.instructions,
    this.prepTimeMinutes,
    this.cookTimeMinutes,
    this.servings,
    this.difficulty,
    this.cuisine,
    this.caloriesPerServing,
    this.tags,
    this.userId,
    this.image,
    this.rating,
    this.reviewCount,
    this.mealType,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'] as int?,
      name: json['name'] as String?,
      ingredients: (json['ingredients'] as List<dynamic>?)?.cast<String>(),
      instructions: (json['instructions'] as List<dynamic>?)?.cast<String>(),
      prepTimeMinutes: json['prepTimeMinutes'] as int?,
      cookTimeMinutes: json['cookTimeMinutes'] as int?,
      servings: json['servings'] as int?,
      difficulty: json['difficulty'] as String?,
      cuisine: json['cuisine'] as String?,
      caloriesPerServing: (json['caloriesPerServing'] as num?)?.toDouble(), // Handle int/double
      tags: (json['tags'] as List<dynamic>?)?.cast<String>(),
      userId: json['userId'] as int?,
      image: json['image'] as String?,
      rating: (json['rating'] as num?)?.toDouble(), // Handle int/double
      reviewCount: json['reviewCount'] as int?,
      mealType: (json['mealType'] as List<dynamic>?)?.cast<String>(),
    );
  }

  Map<String, dynamic> toJson() {
    // ... (omitted for brevity, but follows your original logic using the final fields)
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    // ... fill out the rest
    return data;
  }
}