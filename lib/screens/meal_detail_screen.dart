
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/meal_detail.dart';
import '../services/api_service.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;

  const MealDetailScreen({super.key, required this.mealId});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final ApiService _api = ApiService();
  MealDetail? _meal;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() async {
    final result = await _api.getMealDetail(widget.mealId);
    setState(() {
      _meal = result;
    });
  }

  void _openYoutube(String url) async {
    await launchUrl(Uri.parse(url));
  }

  @override
  Widget build(BuildContext context) {
    final meal = _meal;

    return Scaffold(
      appBar: AppBar(title: Text(meal?.name ?? 'Рецепт')),
      body: meal == null
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(meal.thumbnail),
            const SizedBox(height: 16),
            Text(meal.name,
                style: const TextStyle(
                    fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            const Text('Состојки',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            for (final item in meal.ingredients)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle_outline, size: 18),
                    const SizedBox(width: 8),
                    Expanded(child: Text(item)),
                  ],
                ),
              ),
            const SizedBox(height: 16),
            const Text('Инструкции',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(meal.instructions),
            const SizedBox(height: 16),
            if (meal.youtube != null)
              ElevatedButton.icon(
                onPressed: () => _openYoutube(meal.youtube!),
                icon: const Icon(Icons.play_circle),
                label: const Text('Гледај на YouTube'),
              ),
          ],
        ),
      ),
    );
  }
}