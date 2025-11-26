import 'package:flutter/material.dart';
import 'package:meals/models/meal_detail.dart';
import 'package:url_launcher/url_launcher.dart';

class MealDetailScreen extends StatelessWidget {
  static const routeName = '/meal-detail';
  const MealDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final meal = ModalRoute.of(context)!.settings.arguments as MealDetail?;

    if (meal == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Meal')),
        body: const Center(child: Text('No meal data provided')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(meal.name),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              meal.thumbnail,
              width: double.infinity,
              height: 240,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const SizedBox(height: 240, child: Center(child: Icon(Icons.image))),
            ),
          ),
          const SizedBox(height: 16),
          Text(meal.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('${meal.category} • ${meal.area}', style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 16),

          const Text('Ingredients', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ...meal.ingredients.entries.map((e) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(children: [
                  const Icon(Icons.check, size: 18),
                  const SizedBox(width: 8),
                  Expanded(child: Text('${e.key} — ${e.value}')),
                ]),
              )),

          const SizedBox(height: 16),
          const Text('Instructions', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(meal.instructions),

          const SizedBox(height: 16),
          if (meal.youtube.trim().isNotEmpty)
            ElevatedButton.icon(
              onPressed: () async {
                final url = Uri.parse(meal.youtube);
                if (await canLaunchUrl(url)) {
                  await launchUrl(url, mode: LaunchMode.externalApplication);
                }
              },
              icon: const Icon(Icons.play_arrow),
              label: const Text('Watch on YouTube'),
            ),
        ]),
      ),
    );
  }
}
