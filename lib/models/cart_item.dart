import 'paket.dart';

class CartItem {
  final Paket paket;
  int quantity; // jumlah bulan langganan

  CartItem({required this.paket, this.quantity = 1});

  int get subtotal => paket.price * quantity;
}