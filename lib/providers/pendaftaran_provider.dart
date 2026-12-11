import 'package:flutter/foundation.dart';
import '../models/pendaftaran.dart';
import '../services/database_service.dart';

class PendaftaranProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService.instance;

  List<Pendaftaran> _daftar = [];
  bool _loading = false;
  String? _error;

  List<Pendaftaran> get daftar => List.unmodifiable(_daftar);
  bool get loading => _loading;
  String? get error => _error;

  Future<void> muat() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _daftar = await _db.ambilSemua();
    } catch (_) {
      _error = 'Gagal memuat riwayat pendaftaran.';
    }
    _loading = false;
    notifyListeners();
  }

  Future<void> tambah(Pendaftaran p) async {
    await _db.tambah(p);
    await muat();
  }

  Future<void> ubah(Pendaftaran p) async {
    await _db.ubah(p);
    await muat();
  }

  Future<void> hapus(int id) async {
    await _db.hapus(id);
    await muat();
  }
}