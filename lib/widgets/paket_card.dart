import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/paket.dart';

class PaketCard extends StatelessWidget {
  final Paket paket;
  final VoidCallback onTap;

  const PaketCard({super.key, required this.paket, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final rupiah = NumberFormat.currency(
        locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

    return Card(
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            SizedBox(
              width: 110,
              height: 110,
              child: Image.network(
                paket.image,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.menu_book, size: 40),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(paket.name,
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text('${paket.meetings} pertemuan · ${paket.frequency}'),
                    const SizedBox(height: 4),
                    Text(
                      '${rupiah.format(paket.price)} / ${paket.unit}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}