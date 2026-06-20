// screens/detail_screen.dart
// Ürün detay sayfası — Navigator.push ile açılır, Route Arguments taşır

import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/cart.dart';

class DetailScreen extends StatefulWidget {
  final Product product;
  final Cart cart;
  final VoidCallback onCartChanged;

  const DetailScreen({
    super.key,
    required this.product,
    required this.cart,
    required this.onCartChanged,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool get _isInCart => widget.cart.contains(widget.product.id);

  void _toggleCart() {
    setState(() {
      if (_isInCart) {
        widget.cart.removeProduct(widget.product.id);
      } else {
        widget.cart.addProduct(widget.product);
      }
    });
    widget.onCartChanged();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isInCart
            ? '${widget.product.title} sepete eklendi'
            : '${widget.product.title} sepetten çıkarıldı'),
        duration: const Duration(seconds: 1),
        backgroundColor: const Color(0xFF1A1A2E),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          // Hero görsel + geri butonu
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: const Color(0xFF1A1A2E),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: Icon(
                  _isInCart ? Icons.shopping_cart : Icons.shopping_cart_outlined,
                  color: Colors.white,
                ),
                onPressed: _toggleCart,
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: Colors.grey[50],
                padding: const EdgeInsets.all(24),
                child: Image.network(
                  product.image,
                  fit: BoxFit.contain,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.image_not_supported,
                    size: 80,
                    color: Colors.grey,
                  ),
                ),
              ),
            ),
          ),

          // İçerik
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Kategori etiketi
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A2E).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      product.category.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A1A2E),
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Ürün adı
                  Text(
                    product.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1A1A2E),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Puan
                  Row(
                    children: [
                      ...List.generate(5, (i) => Icon(
                        i < product.rating.floor() ? Icons.star : Icons.star_border,
                        color: Colors.amber,
                        size: 18,
                      )),
                      const SizedBox(width: 8),
                      Text(
                        '${product.rating} (${product.ratingCount} yorum)',
                        style: const TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Ayırıcı
                  const Divider(),
                  const SizedBox(height: 12),

                  // Açıklama
                  const Text(
                    'Ürün Açıklaması',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E)),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product.description,
                    style: const TextStyle(fontSize: 14, color: Colors.grey, height: 1.6),
                  ),
                  const SizedBox(height: 24),

                  // Özellikler tablosu
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5F7),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        _specRow('Kategori', product.category),
                        _specRow('Puan', '${product.rating}/5'),
                        _specRow('Yorum Sayısı', '${product.ratingCount}'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 100), // Alt buton için boşluk
                ],
              ),
            ),
          ),
        ],
      ),

      // Fiyat + Sepete ekle butonu
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 10, offset: const Offset(0, -4))],
        ),
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Fiyat', style: TextStyle(color: Colors.grey, fontSize: 12)),
                Text(
                  '₺${product.price.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E)),
                ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton(
                onPressed: _toggleCart,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isInCart ? Colors.green : const Color(0xFF1A1A2E),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: Text(
                  _isInCart ? '✓ Sepette' : 'Sepete Ekle',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _specRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: Color(0xFF1A1A2E))),
        ],
      ),
    );
  }
}
