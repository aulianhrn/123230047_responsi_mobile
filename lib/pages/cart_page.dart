import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:responsi_123230037/models/cart.dart';
import 'package:responsi_123230037/pages/detail_page.dart';
import 'package:responsi_123230037/services/cart_service.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final cartService = CartService();

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<Cart>('carts');

    return Scaffold(
      backgroundColor: const Color(0xFFFEFAF6),

      appBar: AppBar(
        title: const Text("Carts"),
        backgroundColor: const Color(0xFF102C57),
        foregroundColor: const Color(0xFFEADBC8),
      ),


      body: ValueListenableBuilder<Box<Cart>>(
        valueListenable: box.listenable(),
        builder: (context, box, _) {
          final items = box.values.toList();

          if (items.isEmpty) {
            return const Center(child: Text("Belum ada cart"));
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,

            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.62,
            ),

            itemBuilder: (context, index) {
              final item = items[index];

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailPage(id: item.id),
                    ),
                  );
                },
                
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),

                  elevation: 3,
                  clipBehavior: Clip.hardEdge,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            item.image.isEmpty
                                ? _ImageFallback()
                                : Image.network(
                                    item.image,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return _ImageFallback();
                                    },
                                  ),

                            Positioned(
                              top: 8,
                              right: 8,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: const Color(
                                    0XFF102C57,
                                  ).withValues(alpha: 0.9),
                                  shape: BoxShape.circle,
                                ),

                                child: IconButton(
                                  onPressed: () {
                                    cartService.delete(item.id);
                                  },

                                  icon: const Icon(
                                    Icons.shopping_basket,
                                    color: Colors.red,
                                    size: 18,
                                  ),

                                  constraints: const BoxConstraints.tightFor(
                                    width: 34,
                                    height: 34,
                                  ),

                                  padding: EdgeInsets.zero,
                                  tooltip: 'Hapus cart',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            const SizedBox(height: 8),

                            Text(
                              item.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF102C57),
                              ),
                            ),

                            const SizedBox(height: 4),

                            Row(
                              children: [
                                const Icon(Icons.star, size: 16),
                                const SizedBox(width: 4),
                                Text(item.rating.toString()),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _ImageFallback extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFEADBC8),
      child: const Icon(Icons.movie, color: Color(0xFF102C57), size: 42),
    );
  }
}