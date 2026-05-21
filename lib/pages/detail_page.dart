import 'package:flutter/material.dart';
import 'package:responsi_123230037/api/api.dart';
import 'package:responsi_123230037/services/cart_service.dart';

class DetailPage extends StatefulWidget {
  final int id;
  const DetailPage({super.key, required this.id});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  Map<String, dynamic>? detail;
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    fetchDetail();
  }

  Future<void> fetchDetail() async {
    try {
      final data = await getDetail(widget.id);

      setState(() {
        detail = data;
        isLoading = false;
        errorMessage = null;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = 'Gagal memuat detail produk';
      });
    }
  }

  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (errorMessage != null || detail == null) {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0XFF102C57),
          foregroundColor: const Color(0XFFEADBC8),
        ),
        body: Center(child: Text(errorMessage ?? 'Detail produk tidak tersedia')),
      );
    }

    final data = detail!;
    final cartService = CartService();

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Color(0xFFFEFAF6),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0XFF102C57),
        onPressed: () {
          cartService.toggle(data);
          setState(() {});
        },
        child: Icon(
          cartService.isCart(int.parse(data['id']))
              ? Icons.favorite
              : Icons.favorite_border,
          color: Colors.red,
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                if (data['image'] != null)
                  Image.network(
                    data['image'],
                    width: double.infinity,
                    height: 300,
                    fit: BoxFit.cover,
                  )
                else
                  Container(
                    width: double.infinity,
                    height: 300,
                    color: const Color(0XFF102C57),
                    child: const Icon(
                      Icons.movie,
                      color: Color(0XFFEADBC8),
                      size: 80,
                    ),
                  ),

                Container(
                  height: 300,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withValues(alpha: 0.5),
                        Colors.transparent,
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data['title'] ?? 'Tanpa Judul',
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Color(0XFF102C57),
                    ),
                  ),

                  Text(data['price'].toString()),

                  Row(
                    children: [
                      Icon(Icons.star, color: Colors.orange),

                      Text(data['rating']['rate'].toString()),
                    ],
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    "Deskripsi",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Color(0XFF102C57),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Text(data["description"])

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}