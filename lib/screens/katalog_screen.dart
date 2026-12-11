import 'package:flutter/material.dart';
import '../models/paket.dart';
import '../services/api_service.dart';
import '../widgets/cart_icon_button.dart';
import '../widgets/paket_card.dart';
import 'detail_screen.dart';
import 'riwayat_screen.dart';

class KatalogScreen extends StatefulWidget {
  const KatalogScreen({super.key});

  @override
  State<KatalogScreen> createState() => _KatalogScreenState();
}

class _KatalogScreenState extends State<KatalogScreen> {
  final ApiService _api = ApiService();
  late Future<List<Paket>> _future;
  String _query = '';
  String _kategori = 'Semua';

  @override
  void initState() {
    super.initState();
    _future = _api.fetchPaket();
  }

  void _muatUlang() {
    setState(() {
      _future = _api.fetchPaket();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TPQ Al-Mustofa'),
        actions: [
          IconButton(
            tooltip: 'Riwayat Pendaftaran',
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RiwayatScreen()),
              );
            },
          ),
          const CartIconButton(),
        ],
      ),
      body: FutureBuilder<List<Paket>>(
        future: _future,
        builder: (context, snapshot) {
          // 1. LOADING
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2. ERROR
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.wifi_off, size: 56),
                    const SizedBox(height: 12),
                    const Text(
                      'Gagal memuat data. Periksa koneksi internet Anda.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _muatUlang,
                      child: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
            );
          }

          final semua = snapshot.data ?? [];

          // 3. EMPTY
          if (semua.isEmpty) {
            return const Center(
              child: Text('Belum ada paket yang tersedia saat ini.'),
            );
          }

          // 4. SUCCESS (dengan pencarian dan filter kategori)
          final kategoriList = ['Semua', ...semua.map((p) => p.category).toSet()];
          final hasil = semua.where((p) {
            final cocokKategori = _kategori == 'Semua' || p.category == _kategori;
            final cocokCari =
                p.name.toLowerCase().contains(_query.toLowerCase());
            return cocokKategori && cocokCari;
          }).toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Cari paket...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) => setState(() => _query = value),
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: kategoriList
                      .map((k) => Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: ChoiceChip(
                              label: Text(k),
                              selected: _kategori == k,
                              onSelected: (_) => setState(() => _kategori = k),
                            ),
                          ))
                      .toList(),
                ),
              ),
              Expanded(
                child: hasil.isEmpty
                    ? const Center(child: Text('Paket tidak ditemukan.'))
                    : ListView.builder(
                        itemCount: hasil.length,
                        itemBuilder: (context, index) {
                          return PaketCard(
                            paket: hasil[index],
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      DetailScreen(paket: hasil[index]),
                                ),
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}