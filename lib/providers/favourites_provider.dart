import 'package:fifth_app/models/meal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FavotiteMealsNotifier extends StateNotifier<List<Meal>> {
  FavotiteMealsNotifier() : super([]);

  bool toggleMealFavoriteStatus(Meal meal) {
    final mealIsFavorite = state.contains(meal);

    if (mealIsFavorite) {
      state = state.where((m) => m.id != meal.id).toList();
      return false;
    } else {
      state = [...state, meal];
      return true;
    }
  }
}

final favoriteMealsProvider =
    StateNotifierProvider<FavotiteMealsNotifier, List<Meal>>((ref) {
  return FavotiteMealsNotifier();
});
