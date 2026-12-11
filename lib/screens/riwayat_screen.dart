import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/pendaftaran.dart';
import '../providers/pendaftaran_provider.dart';

class RiwayatScreen extends StatelessWidget {
  const RiwayatScreen({super.key});

  String _formatTanggal(String iso) {
    try {
      return DateFormat('dd/MM/yyyy HH:mm').format(DateTime.parse(iso));
    } catch (_) {
      return iso;
    }
  }

  // UPDATE: tampilkan form ubah, lalu simpan hasilnya
  Future<void> _ubah(BuildContext context, Pendaftaran p) async {
    final provider = context.read<PendaftaranProvider>();
    final messenger = ScaffoldMessenger.of(context);

    final hasil = await showDialog<Pendaftaran>(
      context: context,
      builder: (_) => _FormUbahDialog(data: p),
    );
    if (hasil == null) return;

    try {
      await provider.ubah(hasil);
      messenger.showSnackBar(
        const SnackBar(content: Text('Data pendaftaran diperbarui')),
      );
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Gagal memperbarui data')),
      );
    }
  }

  // DELETE: wajib konfirmasi dulu
  Future<void> _hapus(BuildContext context, Pendaftaran p) async {
    final provider = context.read<PendaftaranProvider>();
    final messenger = ScaffoldMessenger.of(context);

    final yakin = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus pendaftaran?'),
        content: Text(
          'Pendaftaran ${p.kode} atas nama ${p.nama} akan dihapus permanen.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (yakin != true) return;

    try {
      await provider.hapus(p.id!);
      messenger.showSnackBar(
        const SnackBar(content: Text('Pendaftaran dihapus')),
      );
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Gagal menghapus data')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<PendaftaranProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Pendaftaran')),
      body: _isi(context, prov),
    );
  }

  Widget _isi(BuildContext context, PendaftaranProvider prov) {
    // 1. LOADING
    if (prov.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    // 2. ERROR
    if (prov.error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 56),
              const SizedBox(height: 12),
              Text(prov.error!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => prov.muat(),
                child: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }

    // 3. EMPTY
    if (prov.daftar.isEmpty) {
      return const Center(
        child: Text('Belum ada riwayat pendaftaran.'),
      );
    }

    // 4. SUCCESS
    final rupiah = NumberFormat.currency(
        locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
    final tema = Theme.of(context);

    return ListView.builder(
      itemCount: prov.daftar.length,
      itemBuilder: (context, index) {
        final p = prov.daftar[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      p.kode,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Chip(
                      label: Text(p.status),
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ),
                Text(_formatTanggal(p.tanggal)),
                const Divider(),
                Text(p.nama, style: tema.textTheme.titleMedium),
                Text('${p.program} · usia ${p.usia} tahun'),
                Text('WhatsApp: ${p.whatsapp}'),
                Text('Jadwal: ${p.jadwal}'),
                Text('Alamat/catatan: ${p.alamat}'),
                Text('Pembayaran: ${p.metodeBayar}'),
                const SizedBox(height: 8),
                const Text(
                  'Paket:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(p.items),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Total'),
                    Text(
                      rupiah.format(p.total),
                      style: tema.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: tema.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton.icon(
                      onPressed: () => _ubah(context, p),
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('Ubah'),
                    ),
                    TextButton.icon(
                      onPressed: () => _hapus(context, p),
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Hapus'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _FormUbahDialog extends StatefulWidget {
  final Pendaftaran data;

  const _FormUbahDialog({required this.data});

  @override
  State<_FormUbahDialog> createState() => _FormUbahDialogState();
}

class _FormUbahDialogState extends State<_FormUbahDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _namaCtrl;
  late final TextEditingController _waCtrl;
  late final TextEditingController _alamatCtrl;
  late final TextEditingController _jadwalCtrl;

  @override
  void initState() {
    super.initState();
    _namaCtrl = TextEditingController(text: widget.data.nama);
    _waCtrl = TextEditingController(text: widget.data.whatsapp);
    _alamatCtrl = TextEditingController(
      text: widget.data.alamat == '-' ? '' : widget.data.alamat,
    );
    _jadwalCtrl = TextEditingController(text: widget.data.jadwal);
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _waCtrl.dispose();
    _alamatCtrl.dispose();
    _jadwalCtrl.dispose();
    super.dispose();
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;
    final alamat = _alamatCtrl.text.trim();
    Navigator.pop(
      context,
      widget.data.copyWith(
        nama: _namaCtrl.text.trim(),
        whatsapp: _waCtrl.text.trim(),
        alamat: alamat.isEmpty ? '-' : alamat,
        jadwal: _jadwalCtrl.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Ubah Pendaftaran'),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _namaCtrl,
                decoration: const InputDecoration(labelText: 'Nama Peserta'),
                validator: (value) {
                  final v = value?.trim() ?? '';
                  if (v.isEmpty) return 'Nama peserta wajib diisi';
                  if (v.length < 3) return 'Nama minimal 3 huruf';
                  return null;
                },
              ),
              TextFormField(
                controller: _waCtrl,
                keyboardType: TextInputType.phone,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(labelText: 'Nomor WhatsApp'),
                validator: (value) {
                  final v = value?.trim() ?? '';
                  if (v.isEmpty) return 'Nomor WhatsApp wajib diisi';
                  if (!RegExp(r'^(08|628)[0-9]{8,11}$').hasMatch(v)) {
                    return 'Format tidak valid. Contoh: 081234567890';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _alamatCtrl,
                maxLines: 2,
                decoration:
                    const InputDecoration(labelText: 'Alamat / Catatan'),
              ),
              TextFormField(
                controller: _jadwalCtrl,
                decoration: const InputDecoration(labelText: 'Jadwal Belajar'),
                validator: (value) => (value?.trim().isEmpty ?? true)
                    ? 'Jadwal belajar wajib diisi'
                    : null,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: _simpan,
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}