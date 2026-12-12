import 'package:latlong2/latlong.dart';

/// Haritanın varsayılan merkezi: Konak / İzmir.
/// Sürücü konumu Firebase'den henüz gelmediyse harita buradan açılır.
final LatLng izmirMerkez = LatLng(38.4189, 27.1287);

/// Tek bir servis durağı.
class Durak {
  final String ad;
  final LatLng konum;

  const Durak(this.ad, this.konum);
}

/// Bir servis güzergâhı: sıralı duraklar + sürücü bilgisi.
class Guzergah {
  final String ad;
  final List<Durak> duraklar;
  final String surucuAdi;
  final String surucuTelefon;

  const Guzergah({
    required this.ad,
    required this.duraklar,
    required this.surucuAdi,
    required this.surucuTelefon,
  });

  Durak get baslangic => duraklar.first;
  Durak get bitis => duraklar.last;
}

// Ortak kullanılan duraklar (birden fazla güzergâhta geçenler).
// NOT: Koordinatlar yaklaşıktır; gerçek durak noktalarını
// Google Maps'te sağ tık → koordinatı kopyala ile doğrulayın.
final _konak = Durak('Konak Meydanı', LatLng(38.4189, 27.1287));
final _karsiyaka = Durak('Karşıyaka İskele', LatLng(38.4555, 27.1170));
final _bayrakli = Durak('Bayraklı (Salhane)', LatLng(38.4560, 27.1600));

/// İzmir servis güzergâhları.
/// Sürücü adı ve telefonu ÖRNEK veridir; gerçek bilgilerle değiştirin.
final List<Guzergah> izmirGuzergahlari = [
  Guzergah(
    ad: 'Konak – Ege Üniversitesi',
    duraklar: [
      _konak,
      Durak('Basmane', LatLng(38.4225, 27.1440)),
      Durak('Halkapınar', LatLng(38.4340, 27.1690)),
      Durak('Bornova Metro', LatLng(38.4580, 27.2110)),
      Durak('Ege Üniversitesi', LatLng(38.4560, 27.2270)),
    ],
    surucuAdi: 'Örnek Sürücü',
    surucuTelefon: '+90 5XX XXX XX XX',
  ),
  Guzergah(
    ad: 'Bostanlı – Alsancak',
    duraklar: [
      Durak('Bostanlı İskele', LatLng(38.4570, 27.0950)),
      _karsiyaka,
      _bayrakli,
      Durak('Alsancak Garı', LatLng(38.4390, 27.1480)),
    ],
    surucuAdi: 'Örnek Sürücü',
    surucuTelefon: '+90 5XX XXX XX XX',
  ),
  Guzergah(
    ad: 'DEÜ Tınaztepe – Konak',
    duraklar: [
      Durak('DEÜ Tınaztepe Kampüsü', LatLng(38.3690, 27.2030)),
      Durak('Buca Merkez', LatLng(38.3880, 27.1750)),
      Durak('Şirinyer', LatLng(38.3950, 27.1460)),
      Durak('Üçyol', LatLng(38.4055, 27.1225)),
      _konak,
    ],
    surucuAdi: 'Örnek Sürücü',
    surucuTelefon: '+90 5XX XXX XX XX',
  ),
  Guzergah(
    ad: 'Çiğli – Bayraklı',
    duraklar: [
      Durak('Çiğli Merkez', LatLng(38.4960, 27.0680)),
      Durak('Mavişehir', LatLng(38.4700, 27.0800)),
      _karsiyaka,
      _bayrakli,
    ],
    surucuAdi: 'Örnek Sürücü',
    surucuTelefon: '+90 5XX XXX XX XX',
  ),
  Guzergah(
    ad: 'F. Altay – Adnan Menderes Havalimanı',
    duraklar: [
      Durak('Fahrettin Altay', LatLng(38.3970, 27.0700)),
      Durak('Gaziemir Merkez', LatLng(38.3230, 27.1310)),
      Durak('Adnan Menderes Havalimanı', LatLng(38.2924, 27.1570)),
    ],
    surucuAdi: 'Örnek Sürücü',
    surucuTelefon: '+90 5XX XXX XX XX',
  ),
];

/// Kullanıcının konumuna güzergâhtaki en yakın durağı döndürür.
/// Harita ekranında "Size en yakın durak: ..." satırında gösterilir.
/// null dönerse o satır gizlenir.
Durak? enYakinDurak(LatLng kullaniciKonumu, Guzergah guzergah) {
  // TODO(sizin bölümünüz): en yakın durağı bulun.
  // İpucu: const Distance mesafe = Distance();
  //        mesafe(kullaniciKonumu, durak.konum)  → metre cinsinden mesafe
  return null;
}
