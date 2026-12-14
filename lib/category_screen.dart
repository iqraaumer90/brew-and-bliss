import 'package:flutter/material.dart';
import 'package:animation_of_upload_screen/widgets/coffee_card.dart';

class CategoryScreen extends StatelessWidget {
  final String categoryName;
  final List<Map<String, dynamic>> coffees;
  final ValueChanged<Map<String, dynamic>> onAdd;

  const CategoryScreen({
    super.key,
    required this.categoryName,
    required this.coffees,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDF9),
      appBar: AppBar(
        title: Text(
          categoryName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: coffees.isEmpty
          ? const Center(
              child: Text(
                'No items available',
                style: TextStyle(color: Color(0xFF8D6E63), fontSize: 16),
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: coffees.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.80,
              ),
              itemBuilder: (context, index) {
                final coffee = coffees[index];

                return CoffeeCard(coffee: coffee, onAdd: () => onAdd(coffee));
              },
            ),
    );
  }
}
