import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.dart';
import '../state/cart_state.dart';

class QtyControl extends StatelessWidget {
  final Product product;
  const QtyControl({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartState>();
    final qty = cart.qtyOf(product.id);

    if (qty == 0) {
      return OutlinedButton.icon(
        onPressed: () => cart.add(product),
        icon: const Icon(Icons.add, size: 18),
        label: const Text('Add'),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton.filledTonal(
          onPressed: () => cart.remove(product),
          icon: const Icon(Icons.remove),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text('$qty',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ),
        IconButton.filled(
          onPressed: () => cart.add(product),
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }
}
