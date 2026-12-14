import 'package:animation_of_upload_screen/widgets/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:animation_of_upload_screen/category_screen.dart';
import 'package:animation_of_upload_screen/widgets/coffee_card.dart';

class CoffeeCafe extends StatefulWidget {
  const CoffeeCafe({super.key});

  @override
  State<CoffeeCafe> createState() => _CoffeeCafeState();
}

class _CoffeeCafeState extends State<CoffeeCafe> {
  String searchQuery = '';
  final List<Map<String, dynamic>> cartItems = [];

  int get cartCount => cartItems.length;

  final List<Map<String, dynamic>> coffees = [
    {
      'name': 'Cappuccino',
      'price': '\$4.50',
      'rating': '4.8',
      'image': 'assets/image.png',
    },
    {
      'name': 'Latte',
      'price': '\$4.80',
      'rating': '4.9',
      'image': 'assets/image copy.png',
    },
    {
      'name': 'Espresso',
      'price': '\$3.50',
      'rating': '4.7',
      'image': 'assets/image copy 2.png',
    },
    {
      'name': 'Mocha',
      'price': '\$4.80',
      'rating': '4.8',
      'image': 'assets/image copy 3.png',
    },
    {
      'name': 'Americano',
      'price': '\$3.90',
      'rating': '4.6',
      'image': 'assets/image copy 4.png',
    },
    {
      'name': 'Caramel Latte',
      'price': '\$5.20',
      'rating': '4.9',
      'image': 'assets/image copy 5.png',
    },
    {
      'name': 'Macchiato',
      'price': '\$4.60',
      'rating': '4.7',
      'image': 'assets/image copy 6.png',
    },
    {
      'name': 'Flat White',
      'price': '\$4.70',
      'rating': '4.8',
      'image': 'assets/image copy 7.png',
    },
    {
      'name': 'Cold Brew',
      'price': '\$4.50',
      'rating': '4.8',
      'image': 'assets/image copy 8.png',
    },
    {
      'name': 'Iced Latte',
      'price': '\$5.00',
      'rating': '4.9',
      'image': 'assets/image copy 9.png',
    },
    {
      'name': 'Iced Coffee',
      'price': '\$4.20',
      'rating': '4.7',
      'image': 'assets/image copy 10.png',
    },
    {
      'name': 'Frappe',
      'price': '\$5.50',
      'rating': '4.9',
      'image': 'assets/image copy 11.png',
    },
    {
      'name': 'Affogato',
      'price': '\$5.80',
      'rating': '4.8',
      'image': 'assets/image copy 12.png',
    },
    {
      'name': 'Vanilla Latte',
      'price': '\$5.00',
      'rating': '4.9',
      'image': 'assets/image copy 13.png',
    },
    {
      'name': 'Hazelnut Latte',
      'price': '\$5.30',
      'rating': '4.8',
      'image': 'assets/image copy 14.png',
    },
    {
      'name': 'Irish Coffee',
      'price': '\$5.90',
      'rating': '4.7',
      'image': 'assets/image copy 15.png',
    },
    {
      'name': 'Cortado',
      'price': '\$4.40',
      'rating': '4.6',
      'image': 'assets/image copy 16.png',
    },
    {
      'name': 'Spanish Latte',
      'price': '\$5.20',
      'rating': '4.9',
      'image': 'assets/image copy 17.png',
    },
    {
      'name': 'Dalgona Coffee',
      'price': '\$5.00',
      'rating': '4.8',
      'image': 'assets/image copy 18.png',
    },
    {
      'name': 'Iced Mocha',
      'price': '\$5.30',
      'rating': '4.8',
      'image': 'assets/image copy 19.png',
    },
    {
      'name': 'Breve',
      'price': '\$4.90',
      'rating': '4.7',
      'image': 'assets/image copy 20.png',
    },
    {
      'name': 'Cafe au Lait',
      'price': '\$4.30',
      'rating': '4.6',
      'image': 'assets/image copy 21.png',
    },
    {
      'name': 'Caramel Macchiato',
      'price': '\$5.40',
      'rating': '4.9',
      'image': 'assets/image copy 22.png',
    },
    {
      'name': 'Iced Americano',
      'price': '\$4.20',
      'rating': '4.7',
      'image': 'assets/image copy 23.png',
    },
    {
      'name': 'Turkish Coffee',
      'price': '\$4.60',
      'rating': '4.8',
      'image': 'assets/image copy 24.png',
    },
  ];

  void addToCart(Map<String, dynamic> coffee) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Add to Cart'),
          content: Text('Do you want to add ${coffee['name']} to your cart?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Order Cancelled')),
                );
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  cartItems.add(coffee);
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${coffee['name']} added to cart')),
                );
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  void openCategory(String categoryName, List<String> names) {
    final categoryCoffees = coffees
        .where((coffee) => names.contains(coffee['name']))
        .toList();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CategoryScreen(
          categoryName: categoryName,
          coffees: categoryCoffees,
          onAdd: (coffee) => addToCart(coffee),
        ),
      ),
    );
  }

  Widget categoryButton(String title, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
        decoration: BoxDecoration(
          color: const Color(0xFFF3E9DF),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: const Color(0xFF6F4E37), size: 20),
            const SizedBox(width: 7),
            Text(
              title,
              style: const TextStyle(
                color: Color(0xFF3B241B),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredCoffees = coffees.where((coffee) {
      return coffee['name'].toString().toLowerCase().contains(
        searchQuery.toLowerCase(),
      );
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Brew & Bliss',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 18),
            child: Center(
              child: Badge(
                label: Text('$cartCount'),
                isLabelVisible: cartCount > 0,
                child: IconButton(
                  icon: Icon(Icons.shopping_cart_outlined, size: 26),

                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) {
                          return CartScreen();
                        },
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Find the Best Coffee for You',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3B241B),
                ),
              ),

              const SizedBox(height: 7),

              const Text(
                'Discover your perfect cup of happiness.',
                style: TextStyle(fontSize: 14, color: Color(0xFF8D6E63)),
              ),

              const SizedBox(height: 22),

              // Search Bar
              TextField(
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search for coffee...',
                  hintStyle: const TextStyle(
                    color: Color(0xFF8D6E63),
                    fontSize: 15,
                  ),
                  prefixIcon: const Icon(
                    Icons.search_rounded,
                    color: Color(0xFFA66A43),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(
                      color: Color(0xFFEDE3D9),
                      width: 1.5,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(
                      color: Color(0xFFEDE3D9),
                      width: 1.5,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(
                      color: Color(0xFFA66A43),
                      width: 1.5,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Explore Categories',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3B241B),
                ),
              ),

              const SizedBox(height: 14),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  categoryButton('Hot Coffee', Icons.coffee, () {
                    openCategory('Hot Coffee', [
                      'Cappuccino',
                      'Espresso',
                      'Mocha',
                      'Americano',
                      'Caramel Latte',
                      'Macchiato',
                      'Flat White',
                      'Vanilla Latte',
                      'Hazelnut Latte',
                      'Cortado',
                      'Spanish Latte',
                      'Turkish Coffee',
                    ]);
                  }),

                  categoryButton('Cold Coffee', Icons.ac_unit, () {
                    openCategory('Cold Coffee', [
                      'Cold Brew',
                      'Iced Latte',
                      'Iced Coffee',
                      'Frappe',
                      'Dalgona Coffee',
                      'Iced Mocha',
                      'Iced Americano',
                    ]);
                  }),

                  categoryButton('Desserts', Icons.cake_outlined, () {
                    openCategory('Desserts', []);
                  }),

                  categoryButton('Drinks', Icons.local_drink_outlined, () {
                    openCategory('Drinks', []);
                  }),

                  categoryButton('Tea', Icons.emoji_food_beverage, () {
                    openCategory('Tea', []);
                  }),

                  categoryButton('MilkShakes', Icons.blender_outlined, () {
                    openCategory('MilkShakes', []);
                  }),
                ],
              ),

              const SizedBox(height: 27),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Popular Choices',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3B241B),
                    ),
                  ),

                  Text(
                    '${filteredCoffees.length} items',
                    style: const TextStyle(color: Color(0xFF8D6E63)),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredCoffees.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.80,
                ),
                itemBuilder: (context, index) {
                  final coffee = filteredCoffees[index];

                  return CoffeeCard(
                    coffee: coffee,
                    onAdd: () => addToCart(coffee),
                  );
                },
              ),

              if (filteredCoffees.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(25),
                  child: Center(child: Text('No coffee found')),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
