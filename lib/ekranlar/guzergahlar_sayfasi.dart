import 'package:flutter/material.dart';
import 'package:servis_takip/veri/izmir_guzergahlari.dart';
import 'package:servis_takip/ekranlar/servis_haritasi.dart';
import 'package:servis_takip/ekranlar/profil.dart';

class LocationsPage extends StatefulWidget {
  const LocationsPage({super.key});

  @override
  _LocationsPageState createState() => _LocationsPageState();
}

class _LocationsPageState extends State<LocationsPage> {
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

  void _haritayaGit(Guzergah guzergah) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BusTracking(guzergah: guzergah),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final renkler = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('İzmir Servis Güzergâhları'),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(color: renkler.primary),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(Icons.directions_bus, color: renkler.onPrimary, size: 40),
                  SizedBox(height: 8),
                  Text(
                    'Servis Takip · İzmir',
                    style: TextStyle(color: renkler.onPrimary, fontSize: 22),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.alt_route),
              title: Text('Güzergâh Seç'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Profil'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProfilePage()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Çıkış Yap'),
              onTap: _showLogoutConfirmationDialog,
            ),
          ],
        ),
      ),
      body: ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 8),
        itemCount: izmirGuzergahlari.length,
        itemBuilder: (BuildContext context, int index) {
          final g = izmirGuzergahlari[index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => _haritayaGit(g),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: renkler.primaryContainer,
                          child: Text(
                            '${index + 1}',
                            style: TextStyle(
                              color: renkler.onPrimaryContainer,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            g.ad,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                            ),
                          ),
                        ),
                        Chip(
                          label: Text('${g.duraklar.length} durak'),
                          visualDensity: VisualDensity.compact,
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    // Durakları sırayla göster: A → B → C
                    Text(
                      g.duraklar.map((d) => d.ad).join('  →  '),
                      style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                    ),
                    Divider(height: 24),
                    Row(
                      children: [
                        Icon(Icons.badge_outlined, size: 18),
                        SizedBox(width: 6),
                        Text(g.surucuAdi, style: TextStyle(fontSize: 13)),
                        Spacer(),
                        Icon(Icons.phone_outlined, size: 18),
                        SizedBox(width: 6),
                        Text(g.surucuTelefon, style: TextStyle(fontSize: 13)),
                      ],
                    ),
                    SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: () => _haritayaGit(g),
                        icon: Icon(Icons.map_outlined),
                        label: Text('Haritada Takip Et'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
