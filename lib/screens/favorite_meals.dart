import 'package:flutter/material.dart';
import 'package:lab2/models/meal_detail.dart';
import 'package:lab2/screens/meal_detail_screen.dart';
import 'package:lab2/services/favorites_service.dart';
import 'package:lab2/services/meal_api.dart';

import '../widgets/favorite_meal_card.dart';

class FavoriteMeals extends StatefulWidget {
  const FavoriteMeals({super.key});

  @override
  State<FavoriteMeals> createState() => _FavoriteMealsState();
}

class _FavoriteMealsState extends State<FavoriteMeals> {
  final FavoritesService _favoritesService = FavoritesService();
  late Future<List<MealDetail>> _favoriteFuture;
  final MealApi _mealApi = MealApi();

  @override
  void initState () {
    super.initState();
    _favoriteFuture = _loadFavoriteMeals();
  }

  Future<List<MealDetail>> _loadFavoriteMeals () async {
    final favorites = await _favoritesService.getFavorites();
    final futures = favorites.map((id) => _mealApi.fetchMealDetail(id));
    return await Future.wait(futures);
  }

  Future<void> _onRemoveFavorite (String mealId) async {
    await _favoritesService.toggleFavorite(mealId);

    setState(() {
      _favoriteFuture = _loadFavoriteMeals();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Омилени рецепти")
      ),
      body: FutureBuilder<List<MealDetail>>(
        future: _favoriteFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center (child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("Немаш додадено омилена рецепта."));
          }

          final favoriteMeals = snapshot.data!;

          return ListView.builder(
            itemCount: favoriteMeals.length,
            itemBuilder: (context, index) {
              final meal = favoriteMeals[index];
              return FavoriteMealCard(
                meal: meal,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                       builder: (_) => MealDetailScreen(mealId: meal.id)
                    )
                  ).then((_) {
                    setState(() {
                      _favoriteFuture = _loadFavoriteMeals();
                    });
                  });
                },
                onRemoveFavorite: () {
                  _onRemoveFavorite(meal.id);
                }
              );
            }
          );
        }
      ),
    );
  }
}
