import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';
import '../models/request_product.dart';

class ApiService {
  // Base URL apuntando a tu API local según launchSettings.json
  static const String base = 'http://localhost:5271/api/products';

  static Future<List<Product>> getProducts() async {
    final uri = Uri.parse(base);
    final res = await http.get(uri);
    if (res.statusCode == 200) {
      final List<dynamic> list = json.decode(res.body) as List<dynamic>;
      return list.map((e) => Product.fromJson(e as Map<String, dynamic>)).toList();
    } else {
      throw Exception('Error al listar productos: \${res.statusCode}');
    }
  }

  static Future<Product> getProduct(int id) async {
    final uri = Uri.parse('\$base/\$id');
    final res = await http.get(uri);
    if (res.statusCode == 200) {
      final Map<String, dynamic> map = json.decode(res.body) as Map<String, dynamic>;
      return Product.fromJson(map);
    } else {
      throw Exception('Error al obtener producto: \${res.statusCode}');
    }
  }

  static Future<Product> createProduct(RequestProduct req) async {
    final uri = Uri.parse(base);
    final res = await http.post(uri,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(req.toJson()));
    if (res.statusCode == 201 || res.statusCode == 200) {
      final Map<String, dynamic> map = json.decode(res.body) as Map<String, dynamic>;
      return Product.fromJson(map);
    } else {
      throw Exception('Error al crear producto: \${res.statusCode} - \${res.body}');
    }
  }

  static Future<void> updateProduct(int id, RequestProduct req) async {
    final uri = Uri.parse('\$base/\$id');
    final res = await http.put(uri,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(req.toJson()));
    if (res.statusCode != 204 && res.statusCode != 200) {
      throw Exception('Error al actualizar producto: \${res.statusCode} - \${res.body}');
    }
  }

  static Future<void> deleteProduct(int id) async {
    final uri = Uri.parse('\$base/\$id');
    final res = await http.delete(uri);
    if (res.statusCode != 204 && res.statusCode != 200) {
      throw Exception('Error al eliminar producto: \${res.statusCode} - \${res.body}');
    }
  }
}