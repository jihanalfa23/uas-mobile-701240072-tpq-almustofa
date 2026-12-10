import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/paket.dart';

class ApiService {
  static const String _url =
      'https://raw.githubusercontent.com/jihanalfa23/uas-mobile-701240072-tpq-almustofa/main/data/paket_tpq.json';

  Future<List<Paket>> fetchPaket() async {
    final response =
        await http.get(Uri.parse(_url)).timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(utf8.decode(response.bodyBytes));
      return data
          .map((item) => Paket.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Gagal memuat data (kode ${response.statusCode})');
    }
  }
}