import 'package:hive/hive.dart';
import '/models/cart.dart';

class CartService {
  final Box<Cart> box = Hive.box<Cart>('carts');

  void save(Map<String, dynamic> data) {
    final cart = Cart(
      id: data['id'],
      image: data['image'],
      title: data['title'] ?? 'Tanpa Judul',
      rating: ((data['rating']?['rate'] ?? 0) as num).toDouble(),
      price: data['price'],
    );

    box.put(cart.id, cart);
  }

  void delete(int id) {
    box.delete(id);
  }

  bool isCart(int id) {
    return box.containsKey(id);
  }

  void toggle(Map<String, dynamic> data) {
    final id = data['id'];

    if (box.containsKey(id)) {
      delete(id);
    } else {
      save(data);
    }
  }

  List<Cart> getAll() {
    return box.values.toList();
  }
}
