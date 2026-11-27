import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/qty_control.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(product.emoji, style: const TextStyle(fontSize: 140)),
            ),
            const SizedBox(height: 16),
            Text(product.name,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(product.unit,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 16)),
            const SizedBox(height: 12),
            Row(
              children: [
                Text('৳${product.price.toStringAsFixed(0)}',
                    style: const TextStyle(
                        fontSize: 28, fontWeight: FontWeight.bold)),
                if (product.oldPrice != null) ...[
                  const SizedBox(width: 10),
                  Text('৳${product.oldPrice!.toStringAsFixed(0)}',
                      style: TextStyle(
                          color: Colors.grey.shade500,
                          decoration: TextDecoration.lineThrough,
                          fontSize: 18)),
                ],
              ],
            ),
            const SizedBox(height: 8),
            Text('Category: ${product.category}'),
            const Spacer(),
            Center(child: QtyControl(product: product)),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
