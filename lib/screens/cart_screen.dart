import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/cart_state.dart';
import '../widgets/qty_control.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final _addressController = TextEditingController();
  String _slot = '9 AM - 12 PM';
  String _payment = 'Cash on Delivery';

  static const _slots = ['9 AM - 12 PM', '12 PM - 3 PM', '3 PM - 6 PM', '6 PM - 9 PM'];
  static const _payments = ['Cash on Delivery', 'bKash', 'Nagad'];

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  void _placeOrder(CartState cart) {
    if (_addressController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your delivery address')),
      );
      return;
    }
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Order placed 🎉'),
        content: Text(
            'Total ৳${cart.total.toStringAsFixed(0)}\nDelivery: $_slot\nPayment: $_payment'),
        actions: [
          TextButton(
            onPressed: () {
              cart.clear();
              Navigator.pop(context); // close dialog
              Navigator.pop(context); // back to home
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartState>();
    final items = cart.items;

    return Scaffold(
      appBar: AppBar(title: const Text('My Cart')),
      body: items.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : ListView(
              padding: const EdgeInsets.all(12),
              children: [
                for (final e in items)
                  Card(
                    child: ListTile(
                      leading:
                          Text(e.key.emoji, style: const TextStyle(fontSize: 32)),
                      title: Text(e.key.name),
                      subtitle: Text(
                          '${e.key.unit}  •  ৳${(e.key.price * e.value).toStringAsFixed(0)}'),
                      trailing: QtyControl(product: e.key),
                    ),
                  ),
                const SizedBox(height: 12),
                TextField(
                  controller: _addressController,
                  decoration: const InputDecoration(
                    labelText: 'Delivery address',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: _slot,
                  decoration: const InputDecoration(
                    labelText: 'Delivery slot',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    for (final s in _slots) DropdownMenuItem(value: s, child: Text(s))
                  ],
                  onChanged: (v) => setState(() => _slot = v!),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: _payment,
                  decoration: const InputDecoration(
                    labelText: 'Payment method',
                    border: OutlineInputBorder(),
                  ),
                  items: [
                    for (final p in _payments) DropdownMenuItem(value: p, child: Text(p))
                  ],
                  onChanged: (v) => setState(() => _payment = v!),
                ),
                const SizedBox(height: 16),
                _row('Subtotal', cart.subtotal),
                _row('Delivery', cart.delivery, freeLabel: cart.delivery == 0),
                const Divider(),
                _row('Total', cart.total, bold: true),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => _placeOrder(cart),
                  style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(52)),
                  child: const Text('Place Order'),
                ),
              ],
            ),
    );
  }

  Widget _row(String label, double value,
      {bool bold = false, bool freeLabel = false}) {
    final style = TextStyle(
        fontSize: bold ? 18 : 15,
        fontWeight: bold ? FontWeight.bold : FontWeight.normal);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(freeLabel ? 'Free' : '৳${value.toStringAsFixed(0)}', style: style),
        ],
      ),
    );
  }
}
