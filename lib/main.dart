import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'providers/pendaftaran_provider.dart';
import 'screens/katalog_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => PendaftaranProvider()..muat()),
      ],
      child: const TpqApp(),
    ),
  );
}

class TpqApp extends StatelessWidget {
  const TpqApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TPQ Al-Mustofa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1B5E20)),
      ),
      home: const KatalogScreen(),
    );
  }
}