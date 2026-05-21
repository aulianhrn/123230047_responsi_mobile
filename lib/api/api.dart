import 'dart:convert'; 
import 'package:http/http.dart' as http; 

String apiUrl = 'https://fakestoreapi.com/products'; 

Future<List<dynamic>> getProducts() async { 
  final response = await http.get(Uri.parse(apiUrl)); 
    if (response.statusCode == 200) { 
      final data = jsonDecode(response.body); 
      return data; 
    } else { 
      throw Exception('Failed to load products'); 
    } 
} 

Future<Map<String, dynamic>> getDetail(int id) async {
  final response = await http.get(
    Uri.parse("$apiUrl/$id"),
  );


  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    return data;
  } else {
    throw Exception('Failed to load detail');
  }
}