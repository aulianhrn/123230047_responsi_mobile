import 'package:flutter/material.dart';
import 'package:responsi_123230037/api/api.dart';
import 'package:responsi_123230037/pages/cart_page.dart';
import 'package:responsi_123230037/pages/detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<dynamic> products = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    try {
      final productData = await getProducts();

      setState(() {
        products = productData;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      print('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Shopedia"),
        backgroundColor: Color(0XFF102C57),
        foregroundColor: Color(0XFFEADBC8),

        actions: [ 
          IconButton( 
            onPressed: () {
              Navigator.push(context, 
                MaterialPageRoute(
                  builder: (context) => const CartPage(),
                ),
              );
            },
            icon: const Icon(Icons.shopping_basket), 
            tooltip: 'cart'
          ) 
        ],
      ),


      body: isLoading
        ? const Center(child: CircularProgressIndicator())
        : GridView.builder( 
          padding: const EdgeInsets.all(16),
          itemCount: products.length,

          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,  
            childAspectRatio: 0.8,
          ),

          itemBuilder: (context, index) {
            final product = products[index];

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(id: product['id']),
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
                    Image.network(
                      product['image'],
                      width: double.infinity,
                      height: 130,
                      fit: BoxFit.cover,
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        const SizedBox(width: 8),

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            

                        
                            Text(
                              product['title'],
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Color(0XFF102C57)
                              ),
                            ),

                            SizedBox(height: 5),

                            Text(product['price'].toString()),

                            SizedBox(height: 5),

                            Row(
                              children: [
                                Icon(Icons.star, color: Colors.yellow),

                                Text(product['price'].toString()),

                              ],
                            )
                            
                          ],
                        )
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        ),
    );
  }
}