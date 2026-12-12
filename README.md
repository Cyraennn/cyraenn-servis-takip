# Servis Takip İzmir

**Geliştiren: cyraenn**

İzmir'deki servis araçlarının konumunu canlı takip eden Flutter uygulaması. Sürücü konumunu paylaşır, yolcu servisi haritada görür ve servis yaklaşınca bildirim alır.

## Özellikler
- 5 İzmir güzergâhı ve 20 durak (`lib/veri/izmir_guzergahlari.dart`, koordinatlar yaklaşıktır); seçilen güzergâhın durakları haritada numaralı işaretlerle gösterilir
- OpenStreetMap haritası (`flutter_map`), sürücünün canlı konumu Firebase Realtime Database üzerinden
- Servis yaklaşınca yerel bildirim
- Yolcu ve sürücü girişi (Firebase Authentication)
- Türkçe arayüz ve `tr_TR` yerelleştirme, İzmir renk teması (körfez laciverti + Ege turkuazı)

## Kurulum
1. Firebase'de bir proje açın, Android uygulaması ekleyin (paket adı `com.cyraenn.servis_takip`) ve `google-services.json` dosyasını `android/app/` içine koyun.
2. `.firebaserc` içindeki `FIREBASE_PROJE_ID` yerine kendi proje kimliğinizi yazın; kuralları `firebase deploy --only database,firestore` ile yükleyin.
3. `flutter run`

`google-services.json` yoksa uygulama yine açılır, ama giriş ve canlı konum çalışmaz.

## Atıf
Bu proje, UPES Open topluluğunun *Bus Tracking System* projesinden ([github.com/upes-open/Bus-Tracking-system](https://github.com/upes-open/Bus-Tracking-system)) türetilmiştir.
