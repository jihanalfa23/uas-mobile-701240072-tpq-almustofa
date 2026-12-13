import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/paket.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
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

  void _bukaDetail(Paket paket) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(paket: paket)),
    );
  }

  void _bukaRiwayat() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const RiwayatScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Column(
          children: [
            _header(),
            Expanded(
              child: FutureBuilder<List<Paket>>(
                future: _future,
                builder: (context, snapshot) {
                  // 1. LOADING
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  // 2. ERROR
                  if (snapshot.hasError) {
                    return _pesan(
                      ikon: Icons.wifi_off_rounded,
                      judul: 'Tidak dapat terhubung',
                      isi: 'Gagal memuat data. Periksa koneksi internet Anda.',
                      dapatCobaLagi: true,
                    );
                  }

                  final semua = snapshot.data ?? [];

                  // 3. EMPTY
                  if (semua.isEmpty) {
                    return _pesan(
                      ikon: Icons.menu_book_rounded,
                      judul: 'Belum ada paket',
                      isi: 'Belum ada paket yang tersedia saat ini.',
                    );
                  }

                  // 4. SUCCESS
                  return _daftar(semua);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.hijauTua, AppColors.hijau, AppColors.hijauTerang],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 8, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Logo TPQ di pojok kiri atas
                  Container(
                    width: 56,
                    height: 56,
                    // Potong isi mengikuti bentuk lingkaran
                    clipBehavior: Clip.antiAlias,
                    // Padding agar sudut gambar tidak keluar lingkaran
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.emas, width: 2),
                    ),
                    child: Image.asset(
                      'assets/images/logo.png',
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) =>
                          const Center(
                        child: Text(
                          'TPQ',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.hijau,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Assalamu'alaikum",
                          style: TextStyle(color: AppColors.emas, fontSize: 13),
                        ),
                        Text(
                          'TPQ Al-Mustofa',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Riwayat Pendaftaran',
                    color: Colors.white,
                    icon: const Icon(Icons.history_rounded),
                    onPressed: _bukaRiwayat,
                  ),
                  Theme(
                    data: Theme.of(context).copyWith(
                      iconButtonTheme: IconButtonThemeData(
                        style: IconButton.styleFrom(
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                    child: const CartIconButton(),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Padding(
                padding: EdgeInsets.only(right: 8),
                child: Text(
                  'Belajar mengaji dengan tajwid yang benar, online maupun privat tatap muka.',
                  style: TextStyle(color: Colors.white70, fontSize: 13, height: 1.4),
                ),
              ),
              const SizedBox(height: 14),
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Cari paket ngaji...',
                    prefixIcon: Icon(Icons.search_rounded),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: EdgeInsets.symmetric(vertical: 0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(16)),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onChanged: (value) => setState(() => _query = value),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pesan({
    required IconData ikon,
    required String judul,
    required String isi,
    bool dapatCobaLagi = false,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: AppColors.hijau.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(ikon, size: 48, color: AppColors.hijau),
            ),
            const SizedBox(height: 16),
            Text(
              judul,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              isi,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.black54),
            ),
            if (dapatCobaLagi) ...[
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _muatUlang,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Coba Lagi'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _chip(String kategori) {
    final dipilih = _kategori == kategori;
    final ikon = kategori == 'Semua'
        ? Icons.apps_rounded
        : kategori == 'Online'
            ? Icons.laptop_mac_rounded
            : Icons.home_work_rounded;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        avatar: Icon(
          ikon,
          size: 18,
          color: dipilih ? Colors.white : AppColors.hijau,
        ),
        label: Text(kategori),
        selected: dipilih,
        showCheckmark: false,
        selectedColor: AppColors.hijau,
        backgroundColor: Colors.white,
        labelStyle: TextStyle(
          color: dipilih ? Colors.white : AppColors.hijau,
          fontWeight: FontWeight.w600,
        ),
        side: BorderSide(color: AppColors.hijau.withValues(alpha: 0.3)),
        shape: const StadiumBorder(),
        onSelected: (_) => setState(() => _kategori = kategori),
      ),
    );
  }

  Widget _daftar(List<Paket> semua) {
    final kategoriList = ['Semua', ...semua.map((p) => p.category).toSet()];
    final hasil = semua.where((p) {
      final cocokKategori = _kategori == 'Semua' || p.category == _kategori;
      final cocokCari = p.name.toLowerCase().contains(_query.toLowerCase());
      return cocokKategori && cocokCari;
    }).toList();

    return ListView(
      padding: const EdgeInsets.only(top: 16, bottom: 24),
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(children: kategoriList.map(_chip).toList()),
        ),
        const SizedBox(height: 20),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'Kenapa TPQ Al-Mustofa?',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 130,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: const [
              _Keunggulan(
                ikon: Icons.person_rounded,
                judul: 'Privat 1 lawan 1',
                isi: 'Guru fokus pada bacaan Anda',
              ),
              _Keunggulan(
                ikon: Icons.schedule_rounded,
                judul: 'Jadwal fleksibel',
                isi: 'Bisa diatur dan digeser',
              ),
              _Keunggulan(
                ikon: Icons.video_call_rounded,
                judul: 'Zoom / Meet',
                isi: 'Cukup HP dan internet',
              ),
              _Keunggulan(
                ikon: Icons.chat_rounded,
                judul: 'Laporan WhatsApp',
                isi: 'Pantau kemajuan belajar',
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'Pilihan Paket Belajar',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.hijau.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${hasil.length} paket',
                  style: const TextStyle(
                    color: AppColors.hijau,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        if (hasil.isEmpty)
          const Padding(
            padding: EdgeInsets.all(40),
            child: Center(child: Text('Paket tidak ditemukan.')),
          ),
        ...hasil.map(
          (p) => PaketCard(paket: p, onTap: () => _bukaDetail(p)),
        ),
      ],
    );
  }
}

class _Keunggulan extends StatelessWidget {
  final IconData ikon;
  final String judul;
  final String isi;

  const _Keunggulan({
    required this.ikon,
    required this.judul,
    required this.isi,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.hijau.withValues(alpha: 0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.emas.withValues(alpha: 0.35),
              shape: BoxShape.circle,
            ),
            child: Icon(ikon, size: 20, color: AppColors.hijau),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                judul,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 2),
              Text(
                isi,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11.5, color: Colors.black54),
              ),
            ],
          ),
        ],
      ),
    );
  }
}