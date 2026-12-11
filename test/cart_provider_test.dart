import 'package:flutter_test/flutter_test.dart';
import 'package:tpq_almustofa/models/paket.dart';
import 'package:tpq_almustofa/providers/cart_provider.dart';

void main() {
  Paket buatPaket(int id, int harga) => Paket(
        id: id,
        name: 'Paket $id',
        category: 'Online',
        price: harga,
        unit: 'bulan',
        meetings: 4,
        frequency: '1x seminggu',
        description: 'Data uji',
        features: const ['Fasilitas'],
        image: '',
        isPopular: false,
      );

  group('CartProvider', () {
    test('menambah paket baru menambah jumlah item', () {
      final cart = CartProvider();
      cart.tambah(buatPaket(1, 150000));
      expect(cart.jumlahItem, 1);
    });

    test('menambah paket yang sama menaikkan kuantitas', () {
      final cart = CartProvider();
      final paket = buatPaket(1, 150000);
      cart.tambah(paket);
      cart.tambah(paket);
      expect(cart.jumlahItem, 1);
      expect(cart.items.first.quantity, 2);
    });

    test('total harga = jumlah harga dikali kuantitas', () {
      final cart = CartProvider();
      final a = buatPaket(1, 150000);
      cart.tambah(a);
      cart.tambah(a);
      cart.tambah(buatPaket(2, 280000));
      expect(cart.totalHarga, 580000);
    });

    test('kurangi saat kuantitas 1 menghapus item', () {
      final cart = CartProvider();
      cart.tambah(buatPaket(1, 150000));
      cart.kurangi(1);
      expect(cart.isEmpty, true);
    });

    test('kosongkan menghapus semua item', () {
      final cart = CartProvider();
      cart.tambah(buatPaket(1, 150000));
      cart.tambah(buatPaket(2, 280000));
      cart.kosongkan();
      expect(cart.isEmpty, true);
      expect(cart.totalHarga, 0);
    });
  });
}