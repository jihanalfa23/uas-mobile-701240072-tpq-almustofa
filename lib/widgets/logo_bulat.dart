import 'package:flutter/material.dart';

class LogoBulat extends StatelessWidget {
  final double ukuran;
  final double tebalBorder;
  final Color warnaBorder;

  const LogoBulat({
    super.key,
    required this.ukuran,
    this.tebalBorder = 3,
    this.warnaBorder = const Color(0xFFFFD620),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ukuran,
      height: ukuran,
      padding: EdgeInsets.all(tebalBorder),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: warnaBorder, // ini menjadi cincin emas
      ),
      child: ClipOval(
        child: Container(
          color: Colors.white,
          padding: EdgeInsets.all(ukuran * 0.15),
          child: Image.asset(
            'assets/images/logo.png',
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}