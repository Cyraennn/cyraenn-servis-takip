import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

/// cyraenn: sabit örnek adres yerine giriş yapan kullanıcının e-postası.
/// Firebase yapılandırılmadıysa (google-services.json yok) çökmez.
String _kullaniciEpostasi() {
  try {
    return FirebaseAuth.instance.currentUser?.email ?? 'Giriş yapılmadı';
  } catch (_) {
    return 'Firebase bağlı değil';
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profil'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: Colors.black,
              radius: 95,
              child: Container(
                alignment: Alignment.center,
                child: Icon(
                  Icons.person,
                  size: 120,
                  color: Colors.white,
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              'E-posta: ${_kullaniciEpostasi()}',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Spacer(),
            TextButton(
              onPressed: () {
                // Show dialog for changing password
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: Text('Şifre Değiştir'),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TextField(
                            decoration: InputDecoration(
                              labelText: 'Yeni Şifre',
                            ),
                          ),
                          SizedBox(height: 10),
                          TextField(
                            decoration: InputDecoration(
                              labelText: 'Şifreyi Tekrar Girin',
                            ),
                          ),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            // Handle password change
                            Navigator.of(context).pop();
                          },
                          child: Text('Kaydet'),
                        ),
                        TextButton(
                          onPressed: () {
                            // Close the dialog
                            Navigator.of(context).pop();
                          },
                          child: Text('İptal'),
                        ),
                      ],
                    );
                  },
                );
              },
              child: Text('Şifre Değiştir'),
            ),
          ],
        ),
      ),
    );
  }
}
