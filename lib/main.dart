import 'package:servis_takip/ekranlar/acilis.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:servis_takip/ekranlar/giris_ekrani.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // initialize app
  try {
    await Firebase.initializeApp(); // initialize Firebase
  } catch (e) {
    // google-services.json henüz eklenmediyse uygulama yine de açılsın;
    // giriş ve canlı konum özellikleri Firebase bağlanınca çalışır.
    debugPrint('Firebase başlatılamadı: $e');
  }
  runApp(MyApp()); // run app
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Servis Takip',
      debugShowCheckedModeBanner: false,
      // Türkçe yerelleştirme: Flutter'ın kendi metinleri (geri, kopyala,
      // tarih seçici vb.) da Türkçe görünür.
      locale: const Locale('tr', 'TR'),
      supportedLocales: const [Locale('tr', 'TR')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // İzmir teması: körfez laciverti + Ege turkuazı
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0B3C5D), // körfez laciverti
          secondary: const Color(0xFF00897B), // Ege turkuazı (durak işaretleri)
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0B3C5D),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: splash(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isStudent = true;

  void toggleLoginOption() {
    setState(() {
      isStudent = !isStudent;
    });
  }

  @override
  Widget build(BuildContext context) {
    return UI();
  }
}
