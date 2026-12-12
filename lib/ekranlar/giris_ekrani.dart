import 'package:servis_takip/servisler/kimlik_servisi.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:servis_takip/ekranlar/guzergahlar_sayfasi.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:servis_takip/ekranlar/surucu_giris_sayfasi.dart';
// import 'package:location/location.dart';

class UI extends StatefulWidget {
  const UI({super.key});

  //is a
  @override
  State<UI> createState() => _UIState();
}

class _UIState extends State<UI> {
  final AuthService _auth = AuthService();
  bool isStudent = true;
  late final String email;
  late final String password;
  final _formfield = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  bool passToggle = true;

  late DatabaseReference dbRef;

  void toggleLoginOption() {
    setState(() {
      isStudent = !isStudent;
    });
  }

  @override
  void initState() {
    super.initState();
    dbRef = FirebaseDatabase.instance.ref().child('Students');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'SERVİS TAKİP',
        ),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 60),
          child: Form(
              key: _formfield,
              child: SingleChildScrollView(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    isStudent ? 'GİRİŞ' : 'GİRİŞ',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    keyboardType: TextInputType.emailAddress,
                    controller: emailController,
                    decoration: InputDecoration(
                      labelText: "E-posta",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.email),
                    ),
                    validator: (value) {
                      bool emailValid = RegExp(
                              r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-z0-9]+\.[a-zA-Z]+")
                          .hasMatch(value!);

                      if (value.isEmpty) {
                        return "E-posta girin";
                      } else if (!emailValid) {
                        return "Geçerli bir e-posta girin";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  TextFormField(
                    keyboardType: TextInputType.emailAddress,
                    controller: passController,
                    obscureText: passToggle,
                    decoration: InputDecoration(
                      labelText: "Şifre",
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.lock),
                      suffixIcon: InkWell(
                          onTap: () {
                            setState(() {
                              passToggle = !passToggle;
                            });
                          },
                          child: Icon(passToggle
                              ? Icons.visibility_off
                              : Icons.visibility)),
                    ),
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Şifre girin';
                      } else if (passController.text.length < 9) {
                        return "Şifre en az 10 karakter olmalı";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20),
                  InkWell(
                    onTap: () {
                      Map<String, String> Students = {
                        'email': emailController.text,
                        'password': passController.text,
                      };

                      dbRef.push().set(Students);

                      FirebaseAuth.instance
                          .signInWithEmailAndPassword(
                              email: emailController.text,
                              password: passController.text)
                          .then((value) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (BuildContext context) {
                            return LocationsPage();
                          }),
                        );
                      });
                    },
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.blueAccent,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Center(
                        child: Text(
                          "Giriş Yap",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  TextButton(
                    onPressed: () {
                      if (isStudent) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => DriverLoginPage()),
                        ); 
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => LocationsPage()),
                        );
                      }
                    },
                    child: Text(
                      isStudent ? 'Sürücü olarak giriş yap' : 'Öğrenci olarak giriş yap',
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ],
              ))),
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(StringProperty('password', password));
  }
}
