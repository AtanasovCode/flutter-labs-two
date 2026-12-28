import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import "./recipe_page.dart";

import '../model/food_model.dart';

class FoodPage extends StatefulWidget {
  final String categoryName;

  const FoodPage({super.key, required this.categoryName});

  @override
  State<FoodPage> createState() => _FoodPageState();
}

class _FoodPageState extends State<FoodPage> {
  late Future<List<Food>> _foods;

  @override
  void initState() {
    super.initState();
    _foods = fetchFoods();
  }

  Future<List<Food>> fetchFoods() async {
    final url = Uri.https('www.themealdb.com', '/api/json/v1/1/filter.php', {
      'c': widget.categoryName,
    });
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Something went wrong! ${response.statusCode}');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final meals = data['meals'] as List<dynamic>? ?? [];

    return meals
        .map((meal) => Food.fromJson(meal as Map<String, dynamic>))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.categoryName)),
      body: FutureBuilder<List<Food>>(
        future: _foods,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final foods = snapshot.data!;
          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 2,
            ),
            itemCount: foods.length,
            itemBuilder: (context, index) {
              return Card(
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RecipePage(
                          mealId: foods[index].id,
                        )
                      )
                    );
                  },
                  child: Column(
                    children: [
                      Expanded(
                        child: Image.network(
                          foods[index].img,
                          fit: BoxFit.cover
                        )
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          foods[index].name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
