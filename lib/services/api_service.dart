import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/category_model.dart';
import '../models/meal_model.dart';
import '../models/area_model.dart';
import '../utils/constants.dart';

class ApiService {
  // Reusable HTTP client
  static final http.Client client = http.Client();

  // Common headers for all requests
  static Map<String, String> get headers => {
        'guid': ApiConstants.guid,
        'X-DB-NAME': ApiConstants.dbName,
        'Accept': 'application/json',
      };

  // -------------------
  // Fetch categories
  // -------------------
  static Future<List<Category>> fetchCategories() async {
    final url = Uri.parse('${ApiConstants.baseUrl}categories');
    final response = await client.get(url, headers: headers);

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((json) => Category.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load categories: ${response.statusCode}');
    }
  }

  // -------------------
  // Fetch meals
  // -------------------
  static Future<List<Meal>> fetchMeals({String? category, String? area}) async {
    final queryParams = <String, String>{};
    if (category != null) queryParams['category'] = category;
    if (area != null) queryParams['area'] = area;

    final uri = Uri.parse('${ApiConstants.baseUrl}meals')
        .replace(queryParameters: queryParams);

    final response = await client.get(uri, headers: headers);

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((json) => Meal.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load meals: ${response.statusCode}');
    }
  }

  // -------------------
  // Fetch areas
  // -------------------
  static Future<List<Area>> fetchAreas() async {
    final url = Uri.parse('${ApiConstants.baseUrl}areas');
    final response = await client.get(url, headers: headers);

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((json) => Area.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load areas: ${response.statusCode}');
    }
  }
}
