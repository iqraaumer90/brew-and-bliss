import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDF9),
      appBar: AppBar(
        title: const Text(
          'My Cart',
          style: TextStyle(
            color: Color(0xFF3B241B),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFFFFFDF9),
        foregroundColor: const Color(0xFF3B241B),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'Your Orders',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: Color(0xFF3B241B),
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Freshly brewed, just for you!',
            style: TextStyle(color: Color(0xFF8D6E63)),
          ),
          const SizedBox(height: 20),

          // Cappuccino
          Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF9F2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFEDE3D9)),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6F4E37).withValues(alpha: 0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(
                    'assets/image.png',
                    width: 85,
                    height: 85,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Cappuccino',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF3B241B),
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Smooth & creamy coffee',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF8D6E63),
                        ),
                      ),
                      SizedBox(height: 9),
                      Text(
                        '\$4.50',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF6F4E37),
                        ),
                      ),
                    ],
                  ),
                ),
                const Text(
                  'Qty: 1',
                  style: TextStyle(
                    color: Color(0xFF6F4E37),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // Caramel Latte
          Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF9F2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFEDE3D9)),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6F4E37).withValues(alpha: 0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(
                    'assets/image copy 5.png',
                    width: 85,
                    height: 85,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Caramel Latte',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF3B241B),
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Rich caramel flavor',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF8D6E63),
                        ),
                      ),
                      SizedBox(height: 9),
                      Text(
                        '\$5.20',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF6F4E37),
                        ),
                      ),
                    ],
                  ),
                ),
                const Text(
                  'Qty: 1',
                  style: TextStyle(
                    color: Color(0xFF6F4E37),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // Mocha
          Container(
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF9F2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFEDE3D9)),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6F4E37).withValues(alpha: 0.08),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Image.asset(
                    'assets/image copy 3.png',
                    width: 85,
                    height: 85,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mocha',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF3B241B),
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Chocolate coffee delight',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF8D6E63),
                        ),
                      ),
                      SizedBox(height: 9),
                      Text(
                        '\$4.80',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF6F4E37),
                        ),
                      ),
                    ],
                  ),
                ),
                const Text(
                  'Qty: 1',
                  style: TextStyle(
                    color: Color(0xFF6F4E37),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'Promo Code',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Color(0xFF3B241B),
            ),
          ),
          const SizedBox(height: 10),

          TextField(
            decoration: InputDecoration(
              hintText: 'Enter discount code',
              prefixIcon: const Icon(
                Icons.local_offer_outlined,
                color: Color(0xFFA66A43),
              ),
              suffixText: 'Apply',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: Color(0xFFEDE3D9)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: Color(0xFFEDE3D9)),
              ),
            ),
          ),

          const SizedBox(height: 22),

          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text('Subtotal'), Text('\$14.50')],
          ),
          const SizedBox(height: 12),

          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text('Delivery Fee'), Text('\$2.00')],
          ),

          const Divider(height: 25),

          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total Amount',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3B241B),
                ),
              ),
              Text(
                '\$16.50',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF6F4E37),
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          SizedBox(
            height: 52,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6F4E37),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Order Placed Successfully!')),
                );
              },
              child: const Text(
                'Proceed to Checkout',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
