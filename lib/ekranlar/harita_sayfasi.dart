import 'package:servis_takip/ekranlar/servis_haritasi.dart';
import 'package:flutter/material.dart';

class MapPage extends StatelessWidget {
  final String location;

  const MapPage({super.key, required this.location});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text('Harita - $location'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$location haritası'),
            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.pink,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (BuildContext context) {
                      return BusTracking();
                    },
                  ),
                );
              },
              child: Text('Güzergâh Seç'),
            ),
          ],
        ),
      ),
    );
  }
}
