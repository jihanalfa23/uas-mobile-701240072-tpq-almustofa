import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaCtrl = TextEditingController();
  final _waCtrl = TextEditingController();
  final _usiaCtrl = TextEditingController();
  final _alamatCtrl = TextEditingController();
  final _jadwalCtrl = TextEditingController();

  String? _program;
  String? _metodeBayar;

  static const _programList = [
    "Iqra' dan pengenalan huruf",
    'Tahsin dan tajwid',
    'Tahfidz',
    'Ngaji dewasa dari nol',
  ];

  static const _metodeList = [
    'Transfer Bank',
    'E-Wallet (DANA/OVO/GoPay)',
    'Tunai di pertemuan pertama',
  ];

  @override
  void dispose() {
    _namaCtrl.dispose();
    _waCtrl.dispose();
    _usiaCtrl.dispose();
    _alamatCtrl.dispose();
    _jadwalCtrl.dispose();
    super.dispose();
  }

  void _kirim(String totalText) {
    // Tutup keyboard otomatis
    FocusScope.of(context).unfocus();

    // Hentikan jika ada input yang tidak valid
    if (!_formKey.currentState!.validate()) return;

    // Sementara: dialog uji. Di Tahap 4B diganti penyimpanan ke database.
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Validasi berhasil'),
        content: Text(
          'Data ${_namaCtrl.text.trim()} valid.\nProgram: $_program\nPembayaran: $_metodeBayar\nTotal: $totalText',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final rupiah = NumberFormat.currency(
        locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
    final tema = Theme.of(context);
    final butuhAlamat =
        cart.items.any((i) => i.paket.category == 'Tatap Muka');

    return Scaffold(
      appBar: AppBar(title: const Text('Form Pendaftaran')),
      body: Form(
        key: _formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Ringkasan Pesanan',
                        style: tema.textTheme.titleMedium),
                    const SizedBox(height: 8),
                    ...cart.items.map(
                      (i) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                  '${i.paket.name} × ${i.quantity} bulan'),
                            ),
                            Text(rupiah.format(i.subtotal)),
                          ],
                        ),
                      ),
                    ),
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        Text(
                          rupiah.format(cart.totalHarga),
                          style:
                              const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _namaCtrl,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Nama Peserta',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                final v = value?.trim() ?? '';
                if (v.isEmpty) return 'Nama peserta wajib diisi';
                if (v.length < 3) return 'Nama minimal 3 huruf';
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _waCtrl,
              keyboardType: TextInputType.phone,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Nomor WhatsApp',
                hintText: '081234567890',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                final v = value?.trim() ?? '';
                if (v.isEmpty) return 'Nomor WhatsApp wajib diisi';
                if (!RegExp(r'^(08|628)[0-9]{8,11}$').hasMatch(v)) {
                  return 'Format tidak valid. Contoh: 081234567890';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _usiaCtrl,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Usia Peserta (tahun)',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                final v = value?.trim() ?? '';
                if (v.isEmpty) return 'Usia wajib diisi';
                final usia = int.tryParse(v);
                if (usia == null || usia < 3 || usia > 99) {
                  return 'Usia harus antara 3 sampai 99 tahun';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Program Belajar',
                border: OutlineInputBorder(),
              ),
              items: _programList
                  .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                  .toList(),
              onChanged: (value) => setState(() => _program = value),
              validator: (value) =>
                  value == null ? 'Pilih program belajar' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _alamatCtrl,
              maxLines: 2,
              decoration: InputDecoration(
                labelText: butuhAlamat
                    ? 'Alamat Lengkap'
                    : 'Catatan untuk guru (opsional)',
                border: const OutlineInputBorder(),
              ),
              validator: (value) {
                if (butuhAlamat && (value?.trim().isEmpty ?? true)) {
                  return 'Alamat wajib diisi untuk paket tatap muka';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _jadwalCtrl,
              decoration: const InputDecoration(
                labelText: 'Jadwal Belajar',
                hintText: 'Contoh: Senin dan Kamis, 16.00',
                border: OutlineInputBorder(),
              ),
              validator: (value) => (value?.trim().isEmpty ?? true)
                  ? 'Jadwal belajar wajib diisi'
                  : null,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Metode Pembayaran',
                border: OutlineInputBorder(),
              ),
              items: _metodeList
                  .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                  .toList(),
              onChanged: (value) => setState(() => _metodeBayar = value),
              validator: (value) =>
                  value == null ? 'Pilih metode pembayaran' : null,
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: () => _kirim(rupiah.format(cart.totalHarga)),
            child: const Text('Daftar Sekarang'),
          ),
        ),
      ),
    );
  }
}