# 🌿 Bogor Insight – Aplikasi Informasi Wisata & Kuliner Bogor

Proyek Flutter untuk Tugas Akhir Politeknik Negeri Media Kreatif  
**Program Studi Teknologi Rekayasa Multimedia**  
Oleh: Mayrel Zico Fadlan & Ramadhan Haidar Esa (2026)

---

## 📱 Fitur Utama

| Fitur | Keterangan |
|-------|-----------|
| 🏠 Beranda | Carousel destinasi unggulan, kategori, kuliner populer |
| 🗺️ Destinasi Wisata | Daftar wisata alam, budaya, museum + filter + grid/list view |
| 🍜 Kuliner | Daftar kuliner khas Bogor dengan info lengkap |
| 📍 Peta | Google Maps dengan marker wisata & kuliner |
| 🔍 Pencarian | Cari destinasi & kuliner secara real-time |
| ❤️ Favorit | Simpan destinasi & kuliner favorit |
| 📄 Detail | Halaman detail lengkap dengan petunjuk arah |

---

## 🚀 Cara Setup & Menjalankan

### Prasyarat
- Flutter SDK ≥ 3.0.0 ([Download](https://flutter.dev/docs/get-started/install))
- Android Studio / VS Code
- Google Maps API Key

### Langkah Instalasi

1. **Clone / ekstrak** proyek ini ke folder lokal

2. **Ambil dependencies:**
   ```bash
   flutter pub get
   ```

3. **Setup Google Maps API Key:**

   Daftar di [Google Cloud Console](https://console.cloud.google.com/), aktifkan **Maps SDK for Android** dan **Maps SDK for iOS**.

   - **Android** → edit `android/app/src/main/AndroidManifest.xml`:
     ```xml
     <meta-data
         android:name="com.google.android.geo.API_KEY"
         android:value="ISI_API_KEY_ANDA_DISINI"/>
     ```

   - **iOS** → edit `ios/Runner/AppDelegate.swift`:
     ```swift
     GMSServices.provideAPIKey("ISI_API_KEY_ANDA_DISINI")
     ```

4. **Jalankan aplikasi:**
   ```bash
   flutter run
   ```

5. **Build APK:**
   ```bash
   flutter build apk --release
   # APK tersimpan di: build/app/outputs/flutter-apk/app-release.apk
   ```

---

## 📁 Struktur Proyek

```
lib/
├── main.dart                    # Entry point
├── theme/
│   └── app_theme.dart           # Tema & warna aplikasi
├── models/
│   ├── destination.dart         # Model data Destination & CulinarySpot
│   └── app_provider.dart        # State management (Provider)
├── data/
│   └── bogor_data.dart          # Database statis wisata & kuliner Bogor
├── screens/
│   ├── splash_screen.dart       # Splash screen animasi
│   ├── main_navigation.dart     # Bottom navigation
│   ├── home_screen.dart         # Beranda (carousel, kategori)
│   ├── destinations_screen.dart # Daftar wisata + filter
│   ├── culinary_screen.dart     # Daftar kuliner
│   ├── map_screen.dart          # Peta Google Maps
│   ├── search_screen.dart       # Pencarian
│   ├── destination_detail_screen.dart  # Detail wisata
│   ├── culinary_detail_screen.dart     # Detail kuliner
│   └── profile_screen.dart      # Profil & favorit
└── widgets/
    ├── destination_card.dart    # Card komponen destinasi
    └── culinary_card.dart       # Card komponen kuliner
```

---

## 🎨 Desain & Teknologi

- **Framework:** Flutter (Dart)
- **State Management:** Provider
- **Maps:** Google Maps Flutter
- **UI:** Material Design 3 + Google Fonts (Poppins)
- **Metodologi Pengembangan:** MDLC (Multimedia Development Life Cycle)

---

## 📊 Data Destinasi Wisata

| No | Nama | Kategori | Rating |
|----|------|----------|--------|
| 1 | Kebun Raya Bogor | Alam | ⭐ 4.7 |
| 2 | Curug Nangka | Alam | ⭐ 4.4 |
| 3 | Museum Zoologi Bogor | Museum | ⭐ 4.3 |
| 4 | Taman Safari Indonesia | Alam | ⭐ 4.6 |
| 5 | Istana Bogor | Budaya | ⭐ 4.5 |
| 6 | Curug Bidadari | Alam | ⭐ 4.2 |

## 🍜 Data Kuliner

| No | Nama | Jenis | Rating |
|----|------|-------|--------|
| 1 | Soto Mie Bogor Pak Yusuf | Tradisional | ⭐ 4.6 |
| 2 | Asinan Gedung Dalam | Tradisional | ⭐ 4.5 |
| 3 | Nasi Goreng Pak Eko | Warung Makan | ⭐ 4.4 |
| 4 | Laksa Bogor Pak Salam | Tradisional | ⭐ 4.7 |
| 5 | Restoran Puncak Raya | Restoran | ⭐ 4.5 |
| 6 | Roti Unyil Venus | Oleh-oleh | ⭐ 4.8 |

---

## 🧪 Pengujian

### Black Box Testing
Semua fitur utama telah dirancang sesuai skenario pengujian:
- ✅ Navigasi antar halaman
- ✅ Filter kategori destinasi
- ✅ Pencarian real-time
- ✅ Toggle favorit
- ✅ Buka petunjuk arah (Google Maps)
- ✅ Tampilan peta dengan marker

### Skala Likert (dari laporan)
- 85% responden menilai tampilan **sangat menarik**
- 90% responden menyatakan Maps API **membantu memahami objek wisata**
- 88% guru menyetujui **kelayakan edukatif** aplikasi

---

## 📝 Catatan Pengembangan Lanjutan

Berdasarkan saran dari laporan:
1. Tambahkan **Markerless AR Tracking** (Geospatial AR)
2. Integrasikan **real-time review & rating** pengguna
3. Porting ke **iOS**
4. Tambahkan **CMS** untuk update data destinasi
5. Jalin kerja sama dengan **Dinas Pariwisata Kota Bogor**
