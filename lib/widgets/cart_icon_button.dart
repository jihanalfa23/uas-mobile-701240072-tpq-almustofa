import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../screens/cart_screen.dart';

class CartIconButton extends StatelessWidget {
  const CartIconButton({super.key});

  @override
  Widget build(BuildContext context) {
    final jumlah = context.watch<CartProvider>().jumlahItem;

    return IconButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CartScreen()),
        );
      },
      icon: Badge(
        isLabelVisible: jumlah > 0,
        label: Text('$jumlah'),
        child: const Icon(Icons.shopping_cart_outlined),
      ),
    );
  }
}