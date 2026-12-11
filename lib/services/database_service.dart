import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/pendaftaran.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._();
  DatabaseService._();

  Database? _db;

  Future<Database> get _database async {
    _db ??= await _buka();
    return _db!;
  }

  Future<Database> _buka() async {
    final path = join(await getDatabasesPath(), 'tpq_almustofa.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE pendaftaran (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            kode TEXT NOT NULL,
            tanggal TEXT NOT NULL,
            nama TEXT NOT NULL,
            whatsapp TEXT NOT NULL,
            usia INTEGER NOT NULL,
            program TEXT NOT NULL,
            alamat TEXT NOT NULL,
            jadwal TEXT NOT NULL,
            metode_bayar TEXT NOT NULL,
            items TEXT NOT NULL,
            total INTEGER NOT NULL,
            status TEXT NOT NULL
          )
        ''');
      },
    );
  }

  // CREATE
  Future<int> tambah(Pendaftaran p) async {
    final db = await _database;
    return db.insert('pendaftaran', p.toMap());
  }

  // READ
  Future<List<Pendaftaran>> ambilSemua() async {
    final db = await _database;
    final rows = await db.query('pendaftaran', orderBy: 'id DESC');
    return rows.map((row) => Pendaftaran.fromMap(row)).toList();
  }

  // UPDATE
  Future<int> ubah(Pendaftaran p) async {
    final db = await _database;
    return db.update(
      'pendaftaran',
      p.toMap(),
      where: 'id = ?',
      whereArgs: [p.id],
    );
  }

  // DELETE
  Future<int> hapus(int id) async {
    final db = await _database;
    return db.delete('pendaftaran', where: 'id = ?', whereArgs: [id]);
  }
}