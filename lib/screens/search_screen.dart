
import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final MealApi _mealApi = MealApi();
  final TextEditingController _searchController =
      TextEditingController();

  List<Meal> _meals = [];
  bool _isLoading = false;
  bool _hasSearched = false;
  String _errorMessage = '';

  Future<void> _searchMeals(String query) async {
    if (query.trim().isEmpty) {
      setState(() {
        _meals = [];
        _hasSearched = false;
        _errorMessage = '';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _hasSearched = true;
      _errorMessage = '';
    });

    try {
      final results = await _mealApi.searchMeals(query.trim());

      if (!mounted) return;

      setState(() {
        _meals = results;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _errorMessage = 'Something went wrong. Please try again.';
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        title: const Text(
          'Search Recipes',
          style: TextStyle(fontWeight: FontWeight.bold),
         
        ),
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: TextField(
              controller: _searchController,
              onSubmitted: _searchMeals,
              decoration: InputDecoration(
                hintText: 'Search for a meal...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    _searchMeals('');
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),

          Expanded(
            child: _isLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : _errorMessage.isNotEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(_errorMessage),
                            const SizedBox(height: 10),
                            ElevatedButton(
                              onPressed: () => _searchMeals(
                                _searchController.text,
                              ),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      )
                    : !_hasSearched
                        ? const Center(
                            child: Text(
                              'Search for your favourite recipes!',
                              style: TextStyle(fontSize: 16),
                            ),
                          )
                        : _meals.isEmpty
                            ? const Center(
                                child: Text(
                                  'No recipes found. Try another name.',
                                  style: TextStyle(fontSize: 16),
                                ),
                              )
                            : GridView.builder(
                                padding: const EdgeInsets.all(12),
                                itemCount: _meals.length,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childAspectRatio: 0.85,
                                ),
                                itemBuilder: (context, index) {
                                  final meal = _meals[index];

                                  return MealCard(
                                    meal: meal,
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              MealDetailScreen(
                                            meal: meal,
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
          ),
        ],
      ),
    );
  }
}
