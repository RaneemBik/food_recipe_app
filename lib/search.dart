import 'package:flutter/material.dart';
import 'recipe.dart'; // Import the recipe class

class Search extends StatefulWidget {
  const Search({super.key});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  final TextEditingController _controllerID = TextEditingController();
  String _errorMessage = ''; // To display error messages or instructions
  List<Recipe> _searchResults = []; // To store matched recipes

  final List<Recipe> recipes = [
    Recipe(
      id: 1,
      title: "Spaghetti Bolognese",
      ingredients: [
        "200g spaghetti",
        "100g minced beef",
        "1 can of tomato sauce",
        "1 onion, chopped",
        "2 cloves of garlic, minced",
        "Salt and pepper to taste",
      ],
      instructions: [
        "Cook the spaghetti according to package instructions.",
        "In a pan, sauté onion and garlic until fragrant.",
        "Add minced beef and cook until browned.",
        "Stir in the tomato sauce and simmer for 10 minutes.",
        "Season with salt and pepper to taste.",
        "Serve the sauce over the cooked spaghetti.",
      ],
      imageUrl: 'assets/images/makrona.jpeg',
      description: "A classic Italian pasta dish with a rich, savory meat sauce.",
      mealType: "Lunch",
    ),
    Recipe(
      id: 2,
      title: "Garlic Bread",
      ingredients: [
        "1 baguette, sliced",
        "1/4 cup melted butter",
        "2 cloves garlic, minced",
        "1 tbsp chopped parsley",
      ],
      instructions: [
        "Mix butter, garlic, and parsley.",
        "Spread the mixture on baguette slices.",
        "Bake at 180°C (350°F) for 10 minutes.",
        "Serve warm.",
      ],
      imageUrl: 'assets/images/garlict.jpeg',
      description: "Crispy, buttery bread with a rich garlic flavor.",
      mealType: "Lunch",
    ),
    Recipe(
      id: 3,
      title: "Beef Stroganoff",
      ingredients: [
        "500g beef strips",
        "1 onion, sliced",
        "2 cloves garlic, minced",
        "1 cup mushrooms, sliced",
        "1 cup beef broth",
        "1 cup sour cream",
        "2 tbsp flour",
        "2 tbsp butter",
        "Salt and pepper to taste",
      ],
      instructions: [
        "Season beef strips with salt and pepper.",
        "In a pan, melt butter and cook beef until browned. Remove and set aside.",
        "Sauté onion, garlic, and mushrooms in the same pan.",
        "Sprinkle flour over the mixture and stir well.",
        "Add beef broth and simmer until thickened.",
        "Stir in sour cream and return the beef to the pan. Simmer for 5 minutes.",
        "Serve over egg noodles or rice.",
      ],
      imageUrl: 'assets/images/beefstron.jpeg',
      description: "A creamy and savory beef dish with mushrooms and a tangy sauce.",
      mealType: "Lunch",
    ),
    Recipe(
      id: 4,
      title: "Chicken Curry",
      ingredients: [
        "500g chicken breast, diced",
        "2 cups coconut milk",
        "1 onion, chopped",
        "2 cloves garlic, minced",
        "1 tbsp curry powder",
        "Salt and pepper to taste"
      ],
      instructions: [
        "Sauté onion and garlic until fragrant.",
        "Add chicken and cook until browned.",
        "Stir in curry powder and mix well.",
        "Add coconut milk and simmer for 20 minutes.",
        "Season with salt and pepper to taste.",
        "Serve with steamed rice."
      ],
      imageUrl: 'assets/images/curry.jpeg',
      description: "A rich, creamy curry made with chicken and coconut milk.",
      mealType: "Lunch",
    ),
    Recipe(
      id: 5,
      title: "Grilled Cheese Sandwich",
      ingredients: [
        "2 slices of bread",
        "2 slices of cheese",
        "1 tbsp butter"
      ],
      instructions: [
        "Butter one side of each bread slice.",
        "Place cheese between unbuttered sides of the bread.",
        "Cook in a pan over medium heat until golden brown.",
        "Flip and cook the other side until cheese melts."
      ],
      imageUrl: 'assets/images/sandwich.jpeg',
      description: "A simple yet delicious sandwich with melted cheese between crispy toast.",
      mealType: "Lunch",
    ),
    Recipe(
      id: 6,
      title: "Beef Tacos",
      ingredients: [
        "200g ground beef",
        "6 taco shells",
        "1 cup shredded lettuce",
        "1 tomato, diced",
        "1/2 cup grated cheese",
        "Taco seasoning"
      ],
      instructions: [
        "Cook ground beef with taco seasoning.",
        "Heat taco shells in the oven.",
        "Fill taco shells with beef, lettuce, tomato, and cheese.",
        "Serve with your favorite salsa or sour cream."
      ],
      imageUrl: 'assets/images/beeftacos.jpeg',
      description: "Spicy and savory beef filling in crispy taco shells.",
      mealType: "Lunch",
    ),
    Recipe(
      id: 7,
      title: "Caeser Salad",
      ingredients: [
        "1 head romaine lettuce",
        "1/2 cup Caesar dressing",
        "1/4 cup grated Parmesan cheese",
        "1 cup croutons"
      ],
      instructions: [
        "Chop lettuce and place in a bowl.",
        "Add dressing and toss to coat.",
        "Top with Parmesan cheese and croutons.",
        "Serve immediately."
      ],
      imageUrl: 'assets/images/caesersalad.jpeg',
      description: "Crisp lettuce with creamy Caesar dressing, Parmesan, and croutons.",
      mealType: "Lunch",
    ),
    Recipe(
      id: 8,
      title: "Vegetable Stir Fry",
      ingredients: [
        "1 cup broccoli florets",
        "1 carrot, sliced",
        "1 bell pepper, sliced",
        "2 tbsp soy sauce",
        "1 tbsp sesame oil",
        "2 cloves garlic, minced"
      ],
      instructions: [
        "Heat sesame oil in a pan.",
        "Add garlic and sauté until fragrant.",
        "Add vegetables and stir-fry for 5-7 minutes.",
        "Add soy sauce and mix well.",
        "Cook for another 2 minutes and serve hot."
      ],
      imageUrl: 'assets/images/vegFry.jpeg',
      description: "A healthy and colorful stir fry of fresh vegetables.",
      mealType: "Lunch",
    ),
    Recipe(
      id: 9,
      title: "Grilled Salmon",
      ingredients: [
        "salmon fillets",
        "1 tbsp olive oil",
        "1 lemon, sliced",
        "2 cloves of garlic, minced",
        "Salt and pepper to taste",
      ],
      instructions: [
        "Preheat grill to medium-high heat.",
        "Brush salmon fillets with olive oil and season with salt, pepper, and minced garlic.",
        "Grill for 6-8 minutes on each side.",
        "Serve with lemon slices.",
      ],
      imageUrl: 'assets/images/grilledsal.jpeg',
      description: "Deliciously grilled salmon with a hint of garlic and fresh lemon.",
      mealType: "Lunch",
    ),
    Recipe(
      id: 10,
      title: "Vegetable Pasta Salad",
      ingredients: [
        "200g pasta",
        "1 cup cherry tomatoes, halved",
        "1/2 cup black olives",
        "1/2 cup diced cucumber",
        "1/4 cup Italian dressing",
      ],
      instructions: [
        "Cook pasta according to package instructions and let cool.",
        "Combine pasta, tomatoes, olives, and cucumber in a bowl.",
        "Toss with Italian dressing and chill before serving.",
      ],
      imageUrl: 'assets/images/vegSalad.jpeg',
      description: "A refreshing pasta salad with crisp vegetables and zesty dressing.",
      mealType: "Lunch",
    ),
    Recipe(
      id: 11,
      title: "Avocado Toast",
      ingredients: [
        "2 slices of bread",
        "1 avocado, mashed",
        "1 tsp lemon juice",
        "Pinch of salt",
        "Optional toppings: cherry tomatoes, eggs, or chili flakes",
      ],
      instructions: [
        "Toast the bread slices.",
        "Mix mashed avocado with lemon juice and salt.",
        "Spread the mixture on toast and add toppings of your choice.",
      ],
      imageUrl: 'assets/images/avocadotoast.jpeg',
      description: "A healthy, creamy avocado spread on crispy toast.",
      mealType: "Breakfast",
    ),
    Recipe(
      id: 12,
      title: "Mango Smoothie",
      ingredients: [
        "1 ripe mango, diced",
        "1/2 cup yogurt",
        "1/2 cup milk",
        "1 tbsp honey",
        "Ice cubes (optional)",
      ],
      instructions: [
        "Blend all ingredients until smooth.",
        "Pour into a glass and serve chilled.",
      ],
      imageUrl: 'assets/images/mango.jpeg',
      description: "A tropical, refreshing smoothie made with mango and yogurt.",
      mealType: "Breakfast",
    ),
    Recipe(
      id: 13,
      title: "Stuffed Bell Peppers",
      ingredients: [
        "4 bell peppers, tops removed, and seeds cleaned",
        "1 cup cooked rice",
        "1/2 cup black beans",
        "1/2 cup corn",
        "1 cup shredded cheese",
        "1 tsp chili powder",
      ],
      instructions: [
        "Preheat oven to 180°C (350°F).",
        "Mix rice, beans, corn, cheese, and chili powder.",
        "Stuff the mixture into bell peppers and bake for 25 minutes.",
      ],
      imageUrl: 'assets/images/suffedbell.jpeg',
      description: "Bell peppers stuffed with rice, beans, corn, and cheese, baked to perfection.",
      mealType: "Lunch",
    ),
    Recipe(
      id: 14,
      title: "Chicken Alfredo Pasta",
      ingredients: [
        "200g pasta",
        "1 cup cooked chicken breast, shredded",
        "1 cup heavy cream",
        "1/2 cup grated Parmesan cheese",
        "2 tbsp butter",
      ],
      instructions: [
        "Cook pasta according to package instructions.",
        "In a pan, melt butter and add cream.",
        "Stir in Parmesan cheese and cook until sauce thickens.",
        "Mix in chicken and pasta, and serve hot.",
      ],
      imageUrl: 'assets/images/chickenalfredo.jpeg',
      description: "A creamy and comforting pasta dish with shredded chicken and Alfredo sauce.",
      mealType: "Lunch",
    ),
    Recipe(
      id: 15,
      title: "Lemon Bars",
      ingredients: [
        "1 cup flour",
        "1/2 cup butter, softened",
        "1/4 cup sugar",
        "3 eggs",
        "1 cup sugar",
        "1/3 cup lemon juice",
      ],
      instructions: [
        "Preheat oven to 175°C (350°F).",
        "Mix flour, butter, and 1/4 cup sugar to form a crust. Press into a baking pan and bake for 10 minutes.",
        "Whisk eggs, 1 cup sugar, and lemon juice. Pour over crust and bake for another 20 minutes.",
        "Cool before slicing into bars.",
      ],
      imageUrl: 'assets/images/lemonbars.jpeg',
      description: "Tangy lemon filling on a buttery crust, perfect for a sweet treat.",
      mealType: "Dessert",
    ),
    Recipe(
      id: 16,
      title: "Chocolate Chip Cookies",
      ingredients: [
        "2 1/4 cups flour",
        "1/2 cup butter, softened",
        "1 cup brown sugar",
        "1 tsp vanilla extract",
        "2 cups chocolate chips",
        "1/2 tsp baking soda",
      ],
      instructions: [
        "Preheat oven to 180°C (350°F).",
        "Mix butter, sugar, and vanilla, then add flour and baking soda.",
        "Fold in chocolate chips.",
        "Drop spoonfuls of dough onto a baking sheet and bake for 10-12 minutes.",
      ],
      imageUrl: 'assets/images/cookies.jpeg',
      description: "Chewy, warm cookies loaded with rich chocolate chips.",
      mealType: "Dessert",
    ),
  ];


  @override
  void dispose() {
    _controllerID.dispose();
    super.dispose();
  }

  void _searchRecipes() {
    String query = _controllerID.text.toLowerCase().trim();
    print('Search Query: $query'); // Debugging line to print the query

    if (query.isEmpty) {
      setState(() {
        _errorMessage = 'Please enter a recipe name, ingredient, or ID.';
        _searchResults.clear();
      });
      return;
    }

    List<Recipe> results = recipes.where((recipe) {
      return recipe.title.toLowerCase().contains(query) ||
          recipe.ingredients.any((ingredient) =>
              ingredient.toLowerCase().contains(query)) ||
          recipe.id.toString().contains(query);
    }).toList();

    setState(() {
      if (results.isEmpty) {
        _errorMessage = 'No recipes found for "$query".';
        _searchResults.clear();
      } else {
        _errorMessage = '';
        _searchResults = results;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Recipes'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search input field
            TextField(
              controller: _controllerID,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter recipe name, ingredient, or ID',
              ),
            ),
            const SizedBox(height: 10),
            // Search button
            ElevatedButton(
              onPressed: _searchRecipes,
              child: const Text('Search'),
            ),
            const SizedBox(height: 10),
            // Display error message if applicable
            if (_errorMessage.isNotEmpty)
              Text(
                _errorMessage,
                style: const TextStyle(fontSize: 16, color: Colors.red),
              ),
            // Display search results
            if (_searchResults.isNotEmpty)
              Expanded(
                child: ListView.builder(
                  itemCount: _searchResults.length,
                  itemBuilder: (context, index) {
                    final recipe = _searchResults[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      elevation: 4,
                      child: ListTile(
                        leading: Image.network(
                          recipe.imageUrl,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                        title: Text(recipe.title),
                        subtitle: Text(
                          'Ingredients: ${recipe.ingredients.join(', ')}',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RecipeDetailPage(recipe: recipe),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

