import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:meals/models/category.dart';
import 'package:meals/models/meal_summary.dart';
import 'package:meals/models/meal_detail.dart';

class ApiService {
  static const String base = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Category>> fetchCategories() async {
    final url = Uri.parse('$base/categories.php');
    final res = await http.get(url);
    if (res.statusCode != 200) return [];
    final data = json.decode(res.body);
    final list = data['categories'] as List<dynamic>? ?? [];
    return list.map((e) => Category.fromJson(e)).toList();
  }

  Future<List<MealSummary>> fetchMealsByCategory(String category) async {
    final url = Uri.parse('$base/filter.php?c=${Uri.encodeComponent(category)}');
    final res = await http.get(url);
    if (res.statusCode != 200) return [];
    final data = json.decode(res.body);
    final list = data['meals'] as List<dynamic>? ?? [];
    return list.map((e) => MealSummary.fromJson(e)).toList();
  }

  Future<MealDetail?> fetchMealDetail(String id) async {
    final url = Uri.parse('$base/lookup.php?i=${Uri.encodeComponent(id)}');
    final res = await http.get(url);
    if (res.statusCode != 200) return null;
    final data = json.decode(res.body);
    final list = data['meals'] as List<dynamic>?;
    if (list == null || list.isEmpty) return null;
    return MealDetail.fromJson(list.first as Map<String, dynamic>);
  }

  Future<MealDetail?> fetchRandomMeal() async {
    final url = Uri.parse('$base/random.php');
    final res = await http.get(url);
    if (res.statusCode != 200) return null;
    final data = json.decode(res.body);
    final list = data['meals'] as List<dynamic>?;
    if (list == null || list.isEmpty) return null;
    return MealDetail.fromJson(list.first as Map<String, dynamic>);
  }

  // Optional: search across all meals by name
  Future<List<MealSummary>> searchMeals(String query) async {
    final url = Uri.parse('$base/search.php?s=${Uri.encodeComponent(query)}');
    final res = await http.get(url);
    if (res.statusCode != 200) return [];
    final data = json.decode(res.body);
    final list = data['meals'] as List<dynamic>?;
    if (list == null) return [];
    return list.map((e) => MealSummary.fromJson(e)).toList();
  }
}
