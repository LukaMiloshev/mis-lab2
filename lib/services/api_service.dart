import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';
import '../models/meal_detail.dart';

class ApiService {
  static const String _base = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Category>> getCategories() async {
    final response = await http.get(Uri.parse('$_base/categories.php'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List list = data['categories'];
      return list.map((c) => Category.fromJson(c)).toList();
    }
    throw Exception('Грешка при вчитување');
  }
  Future<List<Meal>> getMealsByCategory(String category) async {
    final response = await http.get(Uri.parse('$_base/filter.php?c=$category'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List list = data['meals'] ?? [];
      return list.map((m) => Meal.fromJson(m)).toList();
    }
    throw Exception('Грешка при вчитување');
  }

  Future<List<Meal>> searchMeals(String query) async {
    final response = await http.get(Uri.parse('$_base/search.php?s=$query'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List list = data['meals'] ?? []; // API враќа null ако нема резултат
      return list.map((m) => Meal.fromJson(m)).toList();
    }
    throw Exception('Грешка при вчитување');
  }
  Future<MealDetail> getMealDetail(String id) async {
    final response = await http.get(Uri.parse('$_base/lookup.php?i=$id'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return MealDetail.fromJson(data['meals'][0]);
    }
    throw Exception('Грешка при вчитување');
  }

  Future<MealDetail> getRandomMeal() async {
    final response = await http.get(Uri.parse('$_base/random.php'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return MealDetail.fromJson(data['meals'][0]);
    }
    throw Exception('Грешка при вчитување');
  }
}