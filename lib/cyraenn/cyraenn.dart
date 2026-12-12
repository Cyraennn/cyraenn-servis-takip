// cyraenn ortak modülü — tema, logo, imza ve "Hakkında" penceresi.
// Geliştiren: cyraenn
//
// Bu dosya çatallanan uygulamalara cyraenn tarafından eklenmiştir.
// Orijinal geliştiricilerin atıfları README ve "Hakkında" penceresinde korunur.

import 'package:flutter/material.dart';

/// cyraenn marka renkleri: koyu zemin + turuncu vurgu.
class CyraennRenk {
  static const Color turuncu = Color(0xFFFF7A1A);
  static const Color koyuTuruncu = Color(0xFFE0600A);
  static const Color siyah = Color(0xFF0D0D0F);
  static const Color yuzey = Color(0xFF17171B);
  static const Color yuzeyAcik = Color(0xFF222228);
  static const Color metin = Color(0xFFF2F2F2);
  static const Color soluk = Color(0xFF9A9AA3);
}

/// Uygulamanın tamamında kullanılan cyraenn teması (koyu).
ThemeData cyraennTema() {
  final sema = ColorScheme.fromSeed(
    seedColor: CyraennRenk.turuncu,
    brightness: Brightness.dark,
  ).copyWith(
    primary: CyraennRenk.turuncu,
    onPrimary: Colors.black,
    secondary: CyraennRenk.koyuTuruncu,
    surface: CyraennRenk.yuzey,
    onSurface: CyraennRenk.metin,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: sema,
    scaffoldBackgroundColor: CyraennRenk.siyah,
    appBarTheme: const AppBarTheme(
      backgroundColor: CyraennRenk.siyah,
      foregroundColor: CyraennRenk.metin,
      centerTitle: true,
      elevation: 0,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: CyraennRenk.turuncu,
      foregroundColor: Colors.black,
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: CyraennRenk.yuzeyAcik,
      contentTextStyle: TextStyle(color: CyraennRenk.metin),
    ),
  );
}

/// Turuncu halka içinde "C" harfi: cyraenn logosu.
class CyraennLogo extends StatelessWidget {
  const CyraennLogo({super.key, this.boyut = 64});
  final double boyut;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: boyut,
      height: boyut,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: CyraennRenk.siyah,
        border: Border.all(color: CyraennRenk.turuncu, width: boyut * 0.06),
        boxShadow: [
          BoxShadow(
            color: CyraennRenk.turuncu.withValues(alpha: 0.45),
            blurRadius: boyut * 0.3,
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        'C',
        style: TextStyle(
          color: CyraennRenk.turuncu,
          fontSize: boyut * 0.5,
          fontWeight: FontWeight.w800,
          height: 1,
        ),
      ),
    );
  }
}

/// Ekranların altına konan küçük imza satırı.
class CyraennImza extends StatelessWidget {
  const CyraennImza({super.key, this.renk});
  final Color? renk;

  @override
  Widget build(BuildContext context) {
    return Text(
      'cyraenn tarafından geliştirildi',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: renk ?? CyraennRenk.soluk,
        fontSize: 11,
        letterSpacing: 0.6,
      ),
    );
  }
}

/// "Hakkında" penceresi: cyraenn imzası + orijinal geliştiricilerin atfı.
void cyraennHakkindaGoster(
  BuildContext context, {
  required String uygulamaAdi,
  required String orijinalAtif,
  String surum = '1.0.0',
}) {
  showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: CyraennRenk.yuzey,
      icon: const CyraennLogo(boyut: 56),
      title: Text(uygulamaAdi, textAlign: TextAlign.center),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Sürüm $surum', style: const TextStyle(color: CyraennRenk.soluk)),
          const SizedBox(height: 12),
          const Text(
            'Geliştiren: cyraenn',
            style: TextStyle(
              color: CyraennRenk.turuncu,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            orijinalAtif,
            textAlign: TextAlign.center,
            style: const TextStyle(color: CyraennRenk.soluk, fontSize: 12),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Kapat'),
        ),
      ],
    ),
  );
}
