import 'package:flutter/material.dart';

import '../models/category_model.dart';
import '../models/meal_model.dart';
import '../widgets/meal_card.dart';
import '../services/api_service.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  List<Category> categories = [];
  List<Meal> meals = [];

  String? selectedCategory;
  String searchText = '';
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    try {
      categories = await ApiService.fetchCategories();
      meals = await ApiService.fetchMeals();
    } catch (e) {
      debugPrint(e.toString());
    }
    setState(() => isLoading = false);
  }

  Future<void> filterMeals() async {
    setState(() => isLoading = true);

    meals = await ApiService.fetchMeals(
      category: selectedCategory,
    );

    setState(() => isLoading = false);
  }

@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Colors.grey.shade100,
    body: SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // ---------- Search ----------
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search meals...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) => setState(() => searchText = value),
            ),
          ),

          const SizedBox(height: 16),

          // ---------- Categories title ----------
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Categories",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 8),

          // ---------- Horizontal categories ----------
          SizedBox(
            height: 42,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: categories.length + 1,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final isAll = index == 0;
                final category = isAll ? null : categories[index - 1].category;
                final selected = selectedCategory == category;

                return GestureDetector(
                  onTap: () async {
                    selectedCategory = category;
                    await filterMeals();
                    setState(() {});
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 6,
                      horizontal: 14,
                    ),
                    decoration: BoxDecoration(
                      color: selected ? Colors.deepOrange : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Center(
                      child: Text(
                        isAll ? "All" : category!,
                        style: TextStyle(
                          color: selected ? Colors.white : Colors.black87,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          // ---------- Meals title ----------
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Meals",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 8),

          // ---------- Meal list ----------
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: meals
                        .where((m) => m.meal
                            .toLowerCase()
                            .contains(searchText.toLowerCase()))
                        .map((meal) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: MealCard(
                                meal: meal,
                                onTap: () {},
                              ),
                            ))
                        .toList(),
                  ),
          ),
        ],
      ),
    ),
  );
}
}