import 'dart:async';
import 'dart:convert';
import 'package:app_settings/app_settings.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:servis_takip/sabitler/sabitler.dart';
import 'package:servis_takip/ekranlar/profil.dart';
import 'package:servis_takip/ekranlar/guzergahlar_sayfasi.dart';
import 'package:servis_takip/veri/izmir_guzergahlari.dart';
import 'package:servis_takip/cyraenn/cyraenn.dart';

class BusTracking extends StatefulWidget {
  /// Güzergâh listesinden seçilen güzergâh; duraklar haritada gösterilir.
  final Guzergah? guzergah;

  const BusTracking({super.key, this.guzergah});

  @override
  _BusTrackingState createState() => _BusTrackingState();
}

// class Destination extends StatefulWidget {
//   final double destinationLatitude;
//   final double destinationLongitude;

//   Destination({
//     required this.destinationLatitude,
//     required this.destinationLongitude,
//   });
//   // const Destination({Key? key}) : super(key: key);

//   @override
//   State<Destination> createState() => _RealTimeDestLocation();
// }
// Retirieving Destination Location

// class _RealTimeDestLocation extends State<Destination> {
//   final ref = FirebaseDatabase.instance.ref('DestinationLocation');

//   double latitude = 0;
//   double longitude = 0;

//   @override
//   void initState() {
//     super.initState();
//     ref.onValue.listen((event) {
//       final DataSnapshot snapshot = event.snapshot; // Access the DataSnapshot
//       final destinationLocationData = snapshot.value as Map<dynamic, dynamic>?;

//       print(
//           "Destination Location Data: $destinationLocationData"); // Debugging line

//       if (destinationLocationData != null) {
//         setState(() {
//           latitude = destinationLocationData['Latitude'] as double;
//           longitude = destinationLocationData['Longitude'] as double;
//         });

//         if (latitude != null && longitude != null) {
//           print("Latitude: $latitude, Longitude: $longitude");
//           // Use latitude and longitude values here
//         }
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         body: Column(
//       children: [Text(latitude.toString())
//       , Text(longitude.toString())],
//     )); // Empty widget, no UI elements
//   }
// }

class _BusTrackingState extends State<BusTracking> {
  String apiKey = orsapikey; //OpenRouteService API key
  late String distance = '';
  late String time = '';
  bool isLoading = false; //A flag to check the status of the api data loading
  late LatLng sourceLocation = LatLng(0, 0); //For user location
  // late LatLng destinationLocation = LatLng(30.3253,
  //     78.0413); //Destination Location (retrieved from the firebase database; must be connected to firebase)
  late LatLng destinationLocation = LatLng(0, 0);
  // double destinationLatitude = 0; // Initialize with default value
  // double destinationLongitude = 0; // Initialize with default value
  List<LatLng> polylinePoints = [];
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  late DatabaseReference dbRef;
  // Query dbRef2 = FirebaseDatabase.instance.ref().child('DestinationLocation');

  @override
  void initState() {
    super.initState();
    // dbRef2.once().then((snapshot){
    //   if (snapshot.value != null) {
    //     final destinationLocationData = snapshot.value as Map<dynamic, dynamic>?;
    //     if (destinationLocationData != null) {
    //       final latitude = destinationLocationData['Latitude'] as double?;
    //       final longitude = destinationLocationData['Longitude'] as double?;
    //       if (latitude != null && longitude != null) {
    //         setState(() {
    //           destinationLatitude = latitude;
    //           destinationLongitude = longitude;
    //         });
    //       }
    //     }
    //   }
    // });
    // Initialize Firebase Database reference
    try{
      final dbReference = FirebaseDatabase.instance.ref().child('DestinationLocation');
      dbReference.once().then((DatabaseEvent databaseEvent) {
        if (databaseEvent.snapshot.value != null) {
          final destinationLocationData = databaseEvent.snapshot.value as Map<dynamic, dynamic>;
          final latitude = destinationLocationData['latitude'] as double?;
          final longitude = destinationLocationData['longitude'] as double?;
          print(latitude);
          print(longitude);

          if (latitude != null && longitude != null) {
            setState(() {
              destinationLocation = LatLng(latitude, longitude);
            });
          }
        }
      });
    }
    catch (e) {
      throw Exception("Error accessing Firebase Database");
    }

    dbRef = FirebaseDatabase.instance.ref().child('Value');
    initNotifications();
    requestPermission();
  }
  // dbRef.onValue.listen((event) {
  //   if (event.snapshot.value != null) {
  //     final locationString = event.snapshot.value as String;
  //     final regex = RegExp(r'LatLng\(latitude:(.*), longitude:(.*)\)');
  //     final match = regex.firstMatch(locationString);
  //     if (match != null && match.groupCount == 2) {
  //       final latitude = double.parse(match.group(1)!);
  //       final longitude = double.parse(match.group(2)!);
  //       print("Latitude: $latitude, Longitude: $longitude");
  //       setState(() {
  //         destinationLocation = LatLng(latitude, longitude);
  //       });
  //     }
  //   }
  // });

//Permission to access live-location
  Future<void> requestPermission() async {
    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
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
    } else if (permission == LocationPermission.deniedForever) {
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

  //Extraction of Live-location
  Future<void> getCurrentLocation() async {
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    setState(() {
      sourceLocation = LatLng(position.latitude, position.longitude);
    });
    fetchPolyline(sourceLocation, destinationLocation).then((points) {
      setState(() {
        polylinePoints = points;
      });
    });
  }

  //Time format
  String formatTime(double duration) {
    if (duration >= 60) {
      int hours = duration ~/ 60;
      int minutes = (duration % 60).toInt();
      return '$hours sa $minutes dk';
    } else {
      return '${duration.round()} dk';
    }
  }

  //Notification Alert for Bus_Arrival
  Future<void> initNotifications() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    final DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
      requestSoundPermission: true,
      requestBadgePermission: true,
      requestAlertPermission: true,
    );

    final InitializationSettings initializationSettings =
        InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await flutterLocalNotificationsPlugin.initialize(
      settings: initializationSettings,
    );
  }

  Future<void> showNotification() async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
      'bus_arrival_channel',
      'Servis Varışı',
      importance: Importance.max,
      priority: Priority.high,
    );

    const DarwinNotificationDetails iOSPlatformChannelSpecifics =
        DarwinNotificationDetails();

    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: iOSPlatformChannelSpecifics,
    );

    await flutterLocalNotificationsPlugin.show(
      id: 0,
      title: 'Servis yaklaşıyor',
      body: 'Servis 2 dakika içinde gelecek.',
      notificationDetails: platformChannelSpecifics,
    );
  }

  //Calculate distance and time through an API request using OpenRouteService API
  Future<void> calculateDistanceAndTime() async {
    setState(() {
      isLoading = true;
    });

    String url =
        'https://api.openrouteservice.org/v2/directions/driving-car?api_key=$apiKey&start=${sourceLocation.longitude},${sourceLocation.latitude}&end=${destinationLocation.longitude},${destinationLocation.latitude}';

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        final route = jsonResponse['features'][0]['properties'];
        setState(() {
          distance =
              (route['segments'][0]['distance'] / 1000).toStringAsFixed(2) +
                  "km";
          double duration = (route['segments'][0]['duration'] / 60);
          time = formatTime(duration);
        });
        //This will display an alert that the bus is near
        // if (double.parse(time) <= 2) {
        //   showNotification();
        // }
      } else {
        throw Exception('Veriler yüklenemedi');
      }
    } catch (e) {
      print('Hata: $e');
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  //Fetching polylines points via the ORS API
  Future<List<LatLng>> fetchPolyline(LatLng source, LatLng destination) async {
    final response = await http.get(Uri.parse(
        'https://api.openrouteservice.org/v2/directions/driving-car?api_key=$apiKey&start=${source.longitude},${source.latitude}&end=${destination.longitude},${destination.latitude}'));

    if (response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);
      final coordinates =
          jsonResponse['features'][0]['geometry']['coordinates'];
      return coordinates
          .map<LatLng>((coord) => LatLng(coord[1], coord[0]))
          .toList();
    } else {
      throw Exception('Güzergâh çizgisi yüklenemedi');
    }
  }

  void _showLogoutConfirmationDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Çıkış Yap'),
          content: Text('Çıkış yapmak istiyor musunuz?'),
          actions: [
            TextButton(
              onPressed: () {
                // Perform logout operation
                Navigator.of(context).pop();
                // Add your logout logic here
              },
              child: Text('Evet'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Hayır'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isDistanceTimeVisible = distance.isNotEmpty && time.isNotEmpty;
    final guzergah = widget.guzergah;
    // Sürücü konumu Firebase'den gelmediyse (0,0) haritayı Atlantik'te değil,
    // güzergâhın ilk durağında ya da İzmir merkezde aç.
    final bool surucuKonumuVar =
        destinationLocation.latitude != 0 || destinationLocation.longitude != 0;
    final LatLng haritaMerkezi = surucuKonumuVar
        ? destinationLocation
        : (guzergah?.baslangic.konum ?? izmirMerkez);
    final bool kullaniciKonumuVar =
        sourceLocation.latitude != 0 || sourceLocation.longitude != 0;
    final Durak? yakinDurak = (guzergah != null && kullaniciKonumuVar)
        ? enYakinDurak(sourceLocation, guzergah)
        : null;
    return Scaffold(
      appBar: AppBar(
        title: Text(guzergah?.ad ?? 'Servis Takip'),
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              // cyraenn: menü başlığında logo + imza
              child: Row(
                children: [
                  CyraennLogo(boyut: 56),
                  SizedBox(width: 14),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Servis Takip',
                          style: TextStyle(color: Colors.white, fontSize: 22)),
                      CyraennImza(renk: Colors.white70),
                    ],
                  ),
                ],
              ),
            ),
            ListTile(
              title: Text('Güzergâh Seç'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LocationsPage(),
                  ),
                );
              },
            ),
            ListTile(
              title: Text('Profil'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProfilePage(),
                  ),
                );
              },
            ),
            ListTile(
              title: Text('Hakkında'),
              onTap: () => cyraennHakkindaGoster(
                context,
                uygulamaAdi: 'Servis Takip İzmir',
                orijinalAtif: 'UPES Open topluluğunun Bus Tracking System projesinden türetilmiştir.',
              ),
            ),
            ListTile(
              title: Text('Çıkış Yap'),
              onTap: _showLogoutConfirmationDialog,
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: FlutterMap(
              options: MapOptions(
                initialCenter: haritaMerkezi,
                initialZoom: surucuKonumuVar ? 15.0 : 12.5,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  // OSM kullanım kuralı: istekler uygulama kimliğini taşımalı
                  userAgentPackageName: 'com.cyraenn.servis_takip',
                ),
                // Güzergâh durakları: sıra numaralı işaretler
                if (guzergah != null)
                  MarkerLayer(
                    markers: [
                      for (var i = 0; i < guzergah.duraklar.length; i++)
                        Marker(
                          width: 34.0,
                          height: 34.0,
                          point: guzergah.duraklar[i].konum,
                          child: Tooltip(
                            message: guzergah.duraklar[i].ad,
                            child: CircleAvatar(
                              backgroundColor:
                                  Theme.of(context).colorScheme.secondary,
                              child: Text(
                                '${i + 1}',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                MarkerLayer(
                  markers: [
                    Marker(
                      width: 30.0,
                      height: 30.0,
                      point: sourceLocation,
                      child: Container(
                        child: Image.asset(
                          'assets/images/person.png', //Custom Person icon
                          width: 5.0,
                          height: 5.0,
                        ),
                      ),
                    ),
                    Marker(
                      width: 35.0,
                      height: 35.0,
                      point: LatLng(destinationLocation.latitude, destinationLocation.longitude),
                      child: Container(
                        child: Image.asset(
                          'assets/images/busicon.png', //Custom Bus icon
                          width: 5.0,
                          height: 5.0,
                        ),
                      ),
                    ),
                  ],
                ),
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: polylinePoints,
                      strokeWidth: 4.0,
                      color: Colors.blue,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(
                  'Mesafe: $distance',
                  style: TextStyle(fontSize: 16),
                ),
                Text(
                  'Süre: $time',
                  style: TextStyle(fontSize: 16),
                ),
                if (!surucuKonumuVar)
                  Text(
                    'Sürücü konumu bekleniyor…',
                    style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                  ),
                if (yakinDurak != null)
                  Text(
                    'Size en yakın durak: ${yakinDurak.ad}',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                if (!isDistanceTimeVisible)
                  // calculateDistanceAndTime();isLoading ? null : calculateDistanceAndTime,
                  ElevatedButton(
                    onPressed: () {
                      
                      isLoading
                          ? null
                          : calculateDistanceAndTime().then((value) {
                              Map<String, String> values = {
                                'Distance': distance,
                                'Time': time,
                                'sourceLocation': sourceLocation.toString(),
                                'destinationLocation':
                                    destinationLocation.toString(),
                              };
                              dbRef.push().set(values);
                            });
                    },
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.resolveWith<Color>(
                        (Set<WidgetState> states) {
                          if (states.contains(WidgetState.disabled)) {
                            return Colors.grey;
                          }
                          return Colors
                              .blue; //when ORS api data fetching is successful and it is ready to show required data(distance and time)
                        },
                      ),
                    ),
                    child: Text('Mesafe ve Süreyi Göster'),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
