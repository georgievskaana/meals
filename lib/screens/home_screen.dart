import 'package:flutter/material.dart';
import 'package:meals/models/category.dart';
import 'package:meals/screens/category_meals_screen.dart';
import 'package:meals/screens/meal_detail_screen.dart';
import 'package:meals/services/api_service.dart';
import 'package:meals/widgets/category_card.dart';
import '../widgets/search_field.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService api = ApiService();
  List<Category> _all = [];
  List<Category> _filtered = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() async {
    final cats = await api.fetchCategories();
    setState(() {
      _all = cats;
      _filtered = cats;
      _loading = false;
    });
  }

  void _search(String q) {
    setState(() {
      _filtered = _all
          .where((c) => c.name.toLowerCase().contains(q.toLowerCase()))
          .toList();
    });
  }

  void _openRandom() async {
    final meal = await api.fetchRandomMeal(); // must return MealDetail

    if (meal != null) {
      Navigator.pushNamed(
        context,
        MealDetailScreen.routeName,
        arguments: meal, // pass full MealDetail object
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories'),
        actions: [
          IconButton(
            onPressed: _openRandom,
            icon: const Icon(Icons.casino),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                SearchField(
                  hint: 'Search categories',
                  onChanged: _search,
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: _filtered.length,
                    itemBuilder: (ctx, i) => CategoryCard(
                      category: _filtered[i],
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CategoryMealsScreen(
                            categoryName: _filtered[i].name,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
