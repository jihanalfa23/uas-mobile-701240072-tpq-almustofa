import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/cart_provider.dart';
import 'providers/pendaftaran_provider.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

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
      theme: AppTheme.light,
      home: const SplashScreen(),
    );
  }
}