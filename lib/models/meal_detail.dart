class MealDetail {
final String id;
final String name;
final String category;
final String area;
final String instructions;
final String thumbnail;
final String youtube;
final Map<String, String> ingredients; // ingredient -> measure


MealDetail({
required this.id,
required this.name,
required this.category,
required this.area,
required this.instructions,
required this.thumbnail,
required this.youtube,
required this.ingredients,
});


factory MealDetail.fromJson(Map<String, dynamic> j) {
final Map<String, String> ingr = {};
for (int i = 1; i <= 20; i++) {
final ing = j['strIngredient\$i'];
final meas = j['strMeasure\$i'];
if (ing != null && ing.toString().trim().isNotEmpty) {
ingr[ing.toString()] = meas?.toString() ?? '';
}
}
return MealDetail(
id: j['idMeal'] ?? '',
name: j['strMeal'] ?? '',
category: j['strCategory'] ?? '',
area: j['strArea'] ?? '',
instructions: j['strInstructions'] ?? '',
thumbnail: j['strMealThumb'] ?? '',
youtube: j['strYoutube'] ?? '',
ingredients: ingr,
);
}
}