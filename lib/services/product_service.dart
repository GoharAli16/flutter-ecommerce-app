import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ProductService {
  static const String _baseUrl = 'https://fakestoreapi.com';
  
  Future<List<Product>> getProducts() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/products'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load products');
      }
    } catch (e) {
      // Return mock data if API fails
      return _getMockProducts();
    }
  }

  Future<Product> getProductById(String id) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/products/$id'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Product.fromJson(data);
      } else {
        throw Exception('Failed to load product');
      }
    } catch (e) {
      // Return mock product if API fails
      return _getMockProducts().firstWhere((p) => p.id == id);
    }
  }

  List<Product> _getMockProducts() {
    return [
      Product(
        id: '1',
        name: 'iPhone 13 Pro',
        description: 'The most advanced iPhone with Pro camera system',
        price: 999.99,
        imageUrl: 'https://via.placeholder.com/300x300?text=iPhone+13+Pro',
        category: 'Electronics',
        rating: 4.8,
        reviewCount: 1250,
        isInStock: true,
      ),
      Product(
        id: '2',
        name: 'Samsung Galaxy S21',
        description: 'Premium Android smartphone with amazing camera',
        price: 799.99,
        imageUrl: 'https://via.placeholder.com/300x300?text=Galaxy+S21',
        category: 'Electronics',
        rating: 4.6,
        reviewCount: 980,
        isInStock: true,
      ),
      Product(
        id: '3',
        name: 'MacBook Pro 16"',
        description: 'Powerful laptop for professionals',
        price: 2499.99,
        imageUrl: 'https://via.placeholder.com/300x300?text=MacBook+Pro',
        category: 'Electronics',
        rating: 4.9,
        reviewCount: 756,
        isInStock: true,
      ),
      Product(
        id: '4',
        name: 'Nike Air Max 270',
        description: 'Comfortable running shoes',
        price: 150.00,
        imageUrl: 'https://via.placeholder.com/300x300?text=Nike+Air+Max',
        category: 'Fashion',
        rating: 4.4,
        reviewCount: 432,
        isInStock: true,
      ),
      Product(
        id: '5',
        name: 'Adidas Ultraboost 22',
        description: 'High-performance running shoes',
        price: 180.00,
        imageUrl: 'https://via.placeholder.com/300x300?text=Adidas+Ultraboost',
        category: 'Fashion',
        rating: 4.5,
        reviewCount: 321,
        isInStock: true,
      ),
      Product(
        id: '6',
        name: 'Coffee Maker Deluxe',
        description: 'Professional coffee maker for home use',
        price: 299.99,
        imageUrl: 'https://via.placeholder.com/300x300?text=Coffee+Maker',
        category: 'Home',
        rating: 4.3,
        reviewCount: 189,
        isInStock: true,
      ),
    ];
  }
}
