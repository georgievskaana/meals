class MealSummary {
final String id;
final String name;
final String thumbnail;


MealSummary({required this.id, required this.name, required this.thumbnail});


factory MealSummary.fromJson(Map<String, dynamic> j) => MealSummary(
id: j['idMeal'] ?? '',
name: j['strMeal'] ?? '',
thumbnail: j['strMealThumb'] ?? '',
);
}