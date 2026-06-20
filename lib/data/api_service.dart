// data/api_service.dart
// FakeStore API'den ürün verisi çekme servisi

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String _baseUrl = 'https://fakestoreapi.com';

  // Tüm ürünleri getir
  static Future<List<Product>> fetchProducts() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/products'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Product.fromJson(json)).toList();
      } else {
        throw Exception('Ürünler yüklenemedi: ${response.statusCode}');
      }
    } catch (e) {
      // API hatası durumunda örnek veri döndür
      return _mockProducts();
    }
  }

  // Kategorilere göre filtrele
  static Future<List<Product>> fetchByCategory(String category) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/products/category/$category'),
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Product.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  // Offline/Mock veri — API erişilemezse kullanılır
  static List<Product> _mockProducts() {
    return [
      Product(
        id: 1,
        title: 'iPhone 15 Pro',
        description: 'Apple\'ın en güçlü akıllı telefonu. Titanium gövde, A17 Pro çip.',
        price: 34999.99,
        image: 'https://fakestoreapi.com/img/81fAn1hwOAL._AC_SX679_.jpg',
        category: 'electronics',
        rating: 4.8,
        ratingCount: 1250,
      ),
      Product(
        id: 2,
        title: 'MacBook Air M3',
        description: 'Ultra ince ve hafif dizüstü bilgisayar. M3 çip ile inanılmaz performans.',
        price: 54999.00,
        image: 'https://fakestoreapi.com/img/71-3HjGNDUL._AC_SY879._SX._UX._SY._UY_.jpg',
        category: 'electronics',
        rating: 4.9,
        ratingCount: 890,
      ),
      Product(
        id: 3,
        title: 'AirPods Pro',
        description: 'Aktif gürültü engelleme özellikli kablosuz kulaklık.',
        price: 9999.00,
        image: 'https://fakestoreapi.com/img/71YAIFU48IL._AC_UL640_FMwebp_QL65_.jpg',
        category: 'electronics',
        rating: 4.7,
        ratingCount: 2100,
      ),
      Product(
        id: 4,
        title: 'Slim Fit Erkek Gömlek',
        description: 'Premium pamuklu kumaş, modern kesim erkek gömleği.',
        price: 499.90,
        image: 'https://fakestoreapi.com/img/71YXzeOuslL._AC_UY879_.jpg',
        category: 'men\'s clothing',
        rating: 4.1,
        ratingCount: 430,
      ),
      Product(
        id: 5,
        title: 'Kadın Spor Tayt',
        description: 'Yüksek bel, nefes alan kumaş spor tayt.',
        price: 349.00,
        image: 'https://fakestoreapi.com/img/71z3kpMAYsL._AC_UY879_.jpg',
        category: 'women\'s clothing',
        rating: 4.5,
        ratingCount: 670,
      ),
      Product(
        id: 6,
        title: 'Altın Kolye',
        description: '18 ayar altın kaplama, şık tasarım kolye.',
        price: 2499.00,
        image: 'https://fakestoreapi.com/img/71pWzhdJNwL._AC_UL640_FMwebp_QL65_.jpg',
        category: 'jewelery',
        rating: 4.3,
        ratingCount: 320,
      ),
    ];
  }
}
