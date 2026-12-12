// cyraenn — İzmir güzergâh verisi testleri.
import 'package:flutter_test/flutter_test.dart';
import 'package:servis_takip/veri/izmir_guzergahlari.dart';

void main() {
  test('5 güzergâh var ve her birinde durak bulunuyor', () {
    expect(izmirGuzergahlari.length, 5);
    for (final g in izmirGuzergahlari) {
      expect(g.duraklar, isNotEmpty, reason: g.ad);
    }
  });

  test('tüm duraklar İzmir sınırları içinde', () {
    for (final g in izmirGuzergahlari) {
      for (final d in g.duraklar) {
        expect(d.konum.latitude, inInclusiveRange(38.0, 39.0), reason: d.ad);
        expect(d.konum.longitude, inInclusiveRange(26.5, 27.6), reason: d.ad);
      }
    }
  });
}
