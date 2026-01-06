import 'package:flutter/material.dart';
import '../models/category_model.dart';
import '../models/meal_model.dart';
import '../services/api_service.dart';
import '../widgets/category_card.dart';
import '../widgets/meal_card.dart';
import 'meal_by_category_screen.dart';
import 'meal_detail_screen.dart';
import '../widgets/suggested_meal_card.dart';
import './meal_by_area.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Meal>> _suggestedMealsFuture;
  late Future<List<Category>> _categoriesFuture;
  late Future<List<Meal>> _popularMealsFuture;
  late Future<List<String>> _allAreaFuture;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  void _loadData() {
    _suggestedMealsFuture = ApiService.fetchMeals();
    _categoriesFuture = ApiService.fetchCategories();
    _popularMealsFuture = ApiService.fetchMeals();

// Extract unique areas from meals
    _allAreaFuture = ApiService.fetchMeals().then((List<Meal> meals) {
      final Set<String> areaSet = meals
          .map((meal) => meal.area)
          .where((area) => area != null && area.isNotEmpty)
          .cast<String>()
          .toSet();
      final List<String> areas = areaSet.toList();
      areas.sort();
      return areas;
    });
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w800,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildDataList<T>({
    required Future<List<T>> future,
    required double? height,
    required Widget Function(BuildContext, T) itemBuilder,
    Axis scrollDirection = Axis.horizontal,
    bool shrinkWrap = false,
    bool neverScrollable = false,
  }) {
    Widget listView = FutureBuilder<List<T>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
              child: CircularProgressIndicator(color: Colors.deepOrange));
        } else if (snapshot.hasError) {
          return Center(child: Text('Error loading data: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('No items found.'));
        } else {
          final items = snapshot.data!;

          final List<T> displayItems = (T == Meal && height == 120)
              ? (items.length > 3 ? items.sublist(0, 3) : items)
              : items;

          return ListView.separated(
            scrollDirection: scrollDirection,
            shrinkWrap: shrinkWrap,
            physics:
                neverScrollable ? const NeverScrollableScrollPhysics() : null,
            itemCount: displayItems.length,
            separatorBuilder: (_, __) => SizedBox(
              width: scrollDirection == Axis.horizontal ? 8 : 0,
              height: scrollDirection == Axis.vertical ? 16 : 0,
            ),
            itemBuilder: (context, index) {
              return itemBuilder(context, displayItems[index]);
            },
          );
        }
      },
    );

    if (height != null) {
      return SizedBox(height: height, child: listView);
    }
    return listView;
  }

@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Colors.white,
    body: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ---------------- Suggested ----------------
            const Text(
              "Suggested Recipes",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),

            _buildDataList<Meal>(
              future: _suggestedMealsFuture,
              height: 180,
              itemBuilder: (context, meal) => SuggestedMealCard(
                meal: meal,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => MealDetailScreen(meal: meal)),
                  );
                },
              ),
            ),

            const SizedBox(height: 28),

            // ---------------- Areas ----------------
            const Text(
              "Areas",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),

            SizedBox(
              height: 42,
              child: FutureBuilder<List<String>>(
                future: _allAreaFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                        child: CircularProgressIndicator(
                            color: Colors.deepOrange));
                  }
                  if (!snapshot.hasData) return const SizedBox();
                  final areas = snapshot.data!;
                  return ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: areas.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 10),
                    itemBuilder: (_, index) {
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  MealByAreaScreen(areaName: areas[index]),
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 14,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.orange.shade200),
                          ),
                          child: Text(
                            areas[index],
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 28),

            // ---------------- Categories ----------------
            const Text(
              "Browse Categories",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),

            _buildDataList<Category>(
              future: _categoriesFuture,
              height: 120,
              itemBuilder: (context, category) => CategoryCard(
                category: category,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MealByCategoryScreen(
                        categoryName: category.category,
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 28),

            // ---------------- Popular ----------------
            const Text(
              "Popular Meals",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),

            _buildDataList<Meal>(
              future: _popularMealsFuture,
              scrollDirection: Axis.vertical,
              shrinkWrap: true,
              neverScrollable: true,
              height: null,
              itemBuilder: (context, meal) => Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: MealCard(
                  meal: meal,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => MealDetailScreen(meal: meal)),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 50),
          ],
        ),
      ),
    ),
  );
}
}