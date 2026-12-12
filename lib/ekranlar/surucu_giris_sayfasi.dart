import 'package:app_settings/app_settings.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class DriverLoginPage extends StatefulWidget {
  const DriverLoginPage({super.key});

  @override
  _DriverLoginPageState createState() => _DriverLoginPageState();
}

class _DriverLoginPageState extends State<DriverLoginPage> {
  final isLoading = false;
  LatLng DestinationLocation = LatLng(0, 0); // Initialize with default values
  // late LatLng destinationLocation = LatLng(
  //     30.3253, //For driver location
  //     78.0413);
  List<LatLng> polylinePoints = []; // Initialize with an empty list
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  late DatabaseReference dbRef;

  @override
  void initState() {
    super.initState();
    requestPermission();

    dbRef = FirebaseDatabase.instance.ref().child('DestinationLocation');
  }

  Future<void> requestPermission() async {
    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      showDialog(
        context: context,
        builder: (BuildContext context) => AlertDialog(
          title: Text('Konum İzni Gerekli'),
          content:
              Text('Bu uygulamanın düzgün çalışması için konumunuza erişmesi gerekiyor.'),
          actions: <Widget>[
            TextButton(
              child: Text('İptal'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            TextButton(
              child: Text('Ayarlar'),
              onPressed: () => AppSettings.openAppSettings(),
            ),
          ],
        ),
      );
    } else {
      getCurrentLocation();
    }
  }

  Future<void> getCurrentLocation() async {
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    setState(() {
      DestinationLocation = LatLng(position.latitude, position.longitude);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            isLoading
                ? null
                : requestPermission().then((value) {
                    Map<String, double> values = {
                      'latitude': DestinationLocation.latitude,
                      'longitude': DestinationLocation.longitude,
                    };
                    dbRef.push().set(values);
                  });
          },
          child: Text("Konum İzni İste"),
        ),
      ),
    );
  }
}
