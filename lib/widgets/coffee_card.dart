import 'package:flutter/material.dart';

class CoffeeCard extends StatelessWidget {
  final Map<String, dynamic> coffee;
  final VoidCallback onAdd;

  const CoffeeCard({super.key, required this.coffee, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFEDE3D9)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF3B241B).withValues(alpha: 0.07),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(17),
                child: SizedBox(
                  width: double.infinity,
                  child: Image.asset(coffee['image'], fit: BoxFit.cover),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              coffee['name'],
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3B241B),
              ),
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                const Icon(
                  Icons.star_rounded,
                  color: Color(0xFFE6A23C),
                  size: 18,
                ),
                const SizedBox(width: 4),
                Text(
                  coffee['rating'],
                  style: const TextStyle(
                    color: Color(0xFF8D6E63),
                    fontSize: 13,
                  ),
                ),
                const Spacer(),
                Text(
                  coffee['price'],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF754C35),
                  ),
                ),
                const SizedBox(width: 7),
                InkWell(
                  onTap: onAdd,
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      color: const Color(0xFF6F4E37),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
