import 'package:hive/hive.dart';
part 'cart.g.dart';

// bikin box
@HiveType(typeId: 0) 
class Cart extends HiveObject {
  @HiveField(0) 
  final int id; 
  @HiveField(1)
  final String image;
  @HiveField(2)
  final String title;
  @HiveField(3)
  final double rating;
  @HiveField(4)
  final double price;

  Cart({required this.id, required this.image, required this.title, required this.rating, required this.price});
}