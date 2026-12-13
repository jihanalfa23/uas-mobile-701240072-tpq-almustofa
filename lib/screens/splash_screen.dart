import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'katalog_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  static const _hijauTua = Color(0xFF0B3D14);
  static const _hijau = Color(0xFF1B5E20);
  static const _hijauTerang = Color(0xFF2E7D32);
  static const _emas = Color(0xFFFFD54F);

  late final AnimationController _masuk;
  late final AnimationController _denyut;

  late final Animation<double> _bismillah;
  late final Animation<double> _logoMuncul;
  late final Animation<double> _logoSkala;
  late final Animation<double> _judul;
  late final Animation<double> _tagline;
  late final Animation<double> _program;
  late final Animation<double> _tombol;

  @override
  void initState() {
    super.initState();
    // Animasi masuk berjalan sekali, bertahap
    _masuk = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3400),
    )..forward();
    // Cincin cahaya berdenyut terus-menerus
    _denyut = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();

    _bismillah = _tahap(0.00, 0.25);
    _logoMuncul = _tahap(0.10, 0.40);
    _logoSkala = _tahap(0.10, 0.50, Curves.easeOutBack);
    _judul = _tahap(0.40, 0.65);
    _tagline = _tahap(0.55, 0.78);
    _program = _tahap(0.68, 0.90);
    _tombol = _tahap(0.82, 1.00);
  }

  // Membuat animasi yang hanya berjalan pada rentang waktu tertentu
  Animation<double> _tahap(
    double mulai,
    double selesai, [
    Curve kurva = Curves.easeOutCubic,
  ]) {
    return CurvedAnimation(
      parent: _masuk,
      curve: Interval(mulai, selesai, curve: kurva),
    );
  }

  @override
  void dispose() {
    _masuk.dispose();
    _denyut.dispose();
    super.dispose();
  }

  void _mulai() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 700),
        pageBuilder: (context, animation, secondaryAnimation) =>
            const KatalogScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  // Memudar sambil bergeser sedikit ke posisi akhir
  Widget _muncul(Animation<double> anim, Widget child, {double geser = 0.3}) {
    return AnimatedBuilder(
      animation: anim,
      builder: (context, _) {
        return Opacity(
          opacity: anim.value,
          child: Transform.translate(
            offset: Offset(0, geser * 60 * (1 - anim.value)),
            child: child,
          ),
        );
      },
    );
  }

  Widget _cincin(double t) {
    final ukuran = 210 + 100 * t;
    return Container(
      width: ukuran,
      height: ukuran,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: _emas.withValues(alpha: 0.55 * (1 - t)),
          width: 2,
        ),
      ),
    );
  }

  Widget _logo() {
    return FadeTransition(
      opacity: _logoMuncul,
      child: ScaleTransition(
        scale: _logoSkala,
        child: SizedBox(
          width: 320,
          height: 320,
          child: Stack(
            alignment: Alignment.center,
            children: [
              AnimatedBuilder(
                animation: _denyut,
                builder: (context, _) {
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      _cincin(_denyut.value),
                      _cincin((_denyut.value + 0.5) % 1.0),
                    ],
                  );
                },
              ),
              // Lingkaran berisi logo TPQ
              Container(
                width: 210,
                height: 210,
                // Potong isi mengikuti bentuk lingkaran
                clipBehavior: Clip.antiAlias,
                // Padding cukup besar agar sudut gambar tidak keluar lingkaran
                padding: const EdgeInsets.all(26),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: _emas, width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: _emas.withValues(alpha: 0.45),
                      blurRadius: 40,
                      spreadRadius: 6,
                    ),
                  ],
                ),
                child: Image.asset(
                  'assets/images/logo.png',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Center(
                    child: Text(
                      'TPQ',
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: _hijau,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _chip(String teks) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
      ),
      child: Text(
        teks,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _lingkaranHias(double ukuran) {
    return Container(
      width: ukuran,
      height: ukuran,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: 0.05),
        border: Border.all(color: _emas.withValues(alpha: 0.18), width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Stack(
          children: [
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [_hijauTua, _hijau, _hijauTerang],
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: CustomPaint(painter: _PolaIslamiPainter()),
            ),
            Positioned(top: -90, right: -90, child: _lingkaranHias(260)),
            Positioned(bottom: -110, left: -110, child: _lingkaranHias(300)),
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 16,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _muncul(
                          _bismillah,
                          const Text(
                            'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: _emas,
                              fontSize: 24,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          geser: -0.4,
                        ),
                        const SizedBox(height: 8),
                        _logo(),
                        _muncul(
                          _judul,
                          const Column(
                            children: [
                              Text(
                                'TPQ Al-Mustofa',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                "Taman Pendidikan Qur'an",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: _emas,
                                  fontSize: 15,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        _muncul(
                          _tagline,
                          const Text(
                            'Belajar mengaji online & tatap muka untuk anak, remaja, dan dewasa',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                              height: 1.4,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        _muncul(
                          _program,
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            alignment: WrapAlignment.center,
                            children: [
                              _chip("Iqra'"),
                              _chip('Tahsin & Tajwid'),
                              _chip('Tahfidz'),
                              _chip('Ngaji Dewasa'),
                            ],
                          ),
                        ),
                        const SizedBox(height: 32),
                        _muncul(
                          _tombol,
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton.icon(
                              onPressed: _mulai,
                              iconAlignment: IconAlignment.end,
                              style: FilledButton.styleFrom(
                                backgroundColor: _emas,
                                foregroundColor: _hijauTua,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                                shape: const StadiumBorder(),
                                textStyle: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              icon: const Icon(Icons.arrow_forward_rounded),
                              label: const Text('Mulai Belajar'),
                            ),
                          ),
                          geser: 0.5,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Menggambar pola bintang delapan sudut (khas ornamen islami) sebagai latar
class _PolaIslamiPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final garis = Paint()
      ..color = Colors.white.withValues(alpha: 0.07)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    const jarak = 70.0;
    var baris = 0;
    for (double y = 0; y < size.height + jarak; y += jarak) {
      final geser = baris.isEven ? 0.0 : jarak / 2;
      for (double x = -jarak; x < size.width + jarak; x += jarak) {
        _bintang(canvas, Offset(x + geser, y), jarak * 0.38, garis);
      }
      baris++;
    }
  }

  // Bintang delapan sudut = dua persegi yang saling diputar 45 derajat
  void _bintang(Canvas canvas, Offset pusat, double r, Paint cat) {
    for (var k = 0; k < 2; k++) {
      final jalur = Path();
      for (var i = 0; i < 4; i++) {
        final sudut = (math.pi / 2) * i + (math.pi / 4) * k + math.pi / 4;
        final titik = Offset(
          pusat.dx + r * math.cos(sudut),
          pusat.dy + r * math.sin(sudut),
        );
        if (i == 0) {
          jalur.moveTo(titik.dx, titik.dy);
        } else {
          jalur.lineTo(titik.dx, titik.dy);
        }
      }
      jalur.close();
      canvas.drawPath(jalur, cat);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}