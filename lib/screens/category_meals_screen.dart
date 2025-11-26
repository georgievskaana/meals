import 'package:flutter/material.dart';
import 'package:meals/models/meal_summary.dart';
import 'package:meals/services/api_service.dart';
import 'package:meals/widgets/meal_card.dart';
import 'meal_detail_screen.dart';
import '../widgets/search_field.dart';

class CategoryMealsScreen extends StatefulWidget {
  final String categoryName;

  const CategoryMealsScreen({super.key, required this.categoryName});

  @override
  State<CategoryMealsScreen> createState() => _CategoryMealsScreenState();
}

class _CategoryMealsScreenState extends State<CategoryMealsScreen> {
  final ApiService api = ApiService();

  bool _loading = true;
  List<MealSummary> _meals = [];
  List<MealSummary> _filtered = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() async {
    final data = await api.fetchMealsByCategory(widget.categoryName);
    setState(() {
      _meals = data;
      _filtered = data;
      _loading = false;
    });
  }

  void _search(String q) async {
    if (q.trim().isEmpty) {
      setState(() => _filtered = _meals);
      return;
    }
    // You can either do local filter:
    setState(() {
      _filtered = _meals.where((m) => m.name.toLowerCase().contains(q.toLowerCase())).toList();
    });

    // OR use global search endpoint and then filter by category (optional):
    // final results = await api.searchMeals(q);
    // setState(() {
    //   _filtered = results.where((r) => r.thumbnail.isNotEmpty /* + other checks */).toList();
    // });
  }

  void _navigateToMealDetail(String mealId) async {
    final mealDetail = await api.fetchMealDetail(mealId);
    if (mealDetail == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Meal not found')));
      return;
    }

    Navigator.pushNamed(
      context,
      MealDetailScreen.routeName,
      arguments: mealDetail,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.categoryName)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                SearchField(hint: 'Search meals in ${widget.categoryName}', onChanged: _search),
                Expanded(
                  child: _filtered.isEmpty
                      ? const Center(child: Text('No meals found'))
                      : GridView.builder(
                          padding: const EdgeInsets.all(12),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2, childAspectRatio: 0.8, mainAxisSpacing: 12, crossAxisSpacing: 12),
                          itemCount: _filtered.length,
                          itemBuilder: (ctx, i) => MealCard(
                            meal: _filtered[i],
                            onTap: () => _navigateToMealDetail(_filtered[i].id),
                          ),
                        ),
                ),
              ],
            ),
    );
  }
}
