import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/category.dart';


class CategoryCard extends StatelessWidget {
final Category category;
final VoidCallback onTap;


const CategoryCard({super.key, required this.category, required this.onTap});


@override
Widget build(BuildContext context) {
return InkWell(
onTap: onTap,
child: Card(
child: Row(
children: [
SizedBox(
width: 110,
height: 90,
child: CachedNetworkImage(
imageUrl: category.thumbnail,
fit: BoxFit.cover,
placeholder: (c, s) => const Center(child: CircularProgressIndicator()),
errorWidget: (c, s, e) => const Icon(Icons.error),
),
),
const SizedBox(width: 8),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(category.name, style: const TextStyle(fontWeight: FontWeight.bold)),
const SizedBox(height: 6),
Text(
category.description,
maxLines: 3,
overflow: TextOverflow.ellipsis,
),
],
),
)
],
),
),
);
}
}