import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/paket.dart';
import '../providers/cart_provider.dart';
import '../widgets/cart_icon_button.dart';

class DetailScreen extends StatelessWidget {
  final Paket paket;

  const DetailScreen({super.key, required this.paket});

  @override
  Widget build(BuildContext context) {
    final rupiah = NumberFormat.currency(
        locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
    final tema = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(paket.name),
        actions: const [CartIconButton()],
      ),
      body: ListView(
        children: [
          Image.network(
            paket.image,
            height: 220,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const SizedBox(
              height: 220,
              child: Center(child: Icon(Icons.menu_book, size: 64)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Chip(label: Text(paket.category)),
                const SizedBox(height: 8),
                Text(paket.name, style: tema.textTheme.headlineSmall),
                const SizedBox(height: 4),
                Text(
                  '${rupiah.format(paket.price)} / ${paket.unit}',
                  style: tema.textTheme.titleLarge?.copyWith(
                    color: tema.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text('${paket.meetings} pertemuan · ${paket.frequency}'),
                const SizedBox(height: 16),
                Text('Deskripsi', style: tema.textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(paket.description),
                const SizedBox(height: 16),
                Text('Fasilitas', style: tema.textTheme.titleMedium),
                ...paket.features.map(
                  (f) => ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.check_circle,
                        color: tema.colorScheme.primary),
                    title: Text(f),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton.icon(
            onPressed: () {
              context.read<CartProvider>().tambah(paket);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${paket.name} ditambahkan ke keranjang'),
                ),
              );
            },
            icon: const Icon(Icons.add_shopping_cart),
            label: const Text('Tambah ke Keranjang'),
          ),
        ),
      ),
    );
  }
}