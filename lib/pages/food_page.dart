import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';

class FoodPage extends StatefulWidget {
  final String categoryName;

  const FoodPage({super.key, required this.categoryName});

  @override
  State<FoodPage> createState() => _FoodPageState();
}

class _FoodPageState extends State<FoodPage> {
  late Future<List<dynamic>> _foods;

  @override
  void initState() {
    super.initState();
    _foods = fetchFoods();
  }

  Future<List<dynamic>> fetchFoods() async {
    final url = Uri.https(
      'www.themealdb.com',
      '/api/json/v1/1/filter.php',
      {'c': widget.categoryName},
    );
    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Something went wrong! ${response.statusCode}');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return data['meals'] as List<dynamic>? ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.categoryName)),
      body: FutureBuilder<List<dynamic>>(
        future: _foods,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final foods = snapshot.data!;
          return ListView.builder(
            itemCount: foods.length,
            itemBuilder: (context, index) =>
                ListTile(title: Text(foods[index]['strMeal'])),
          );
        },
      ),
    );
  }
}