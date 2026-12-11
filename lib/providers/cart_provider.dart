import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/paket.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);
  bool get isEmpty => _items.isEmpty;
  int get jumlahItem => _items.length;
  int get totalHarga => _items.fold(0, (total, item) => total + item.subtotal);

  void tambah(Paket paket) {
    final index = _items.indexWhere((item) => item.paket.id == paket.id);
    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(paket: paket));
    }
    notifyListeners();
  }

  void kurangi(int paketId) {
    final index = _items.indexWhere((item) => item.paket.id == paketId);
    if (index < 0) return;
    if (_items[index].quantity > 1) {
      _items[index].quantity--;
    } else {
      _items.removeAt(index);
    }
    notifyListeners();
  }

  void hapus(int paketId) {
    _items.removeWhere((item) => item.paket.id == paketId);
    notifyListeners();
  }

  void kosongkan() {
    _items.clear();
    notifyListeners();
  }
}