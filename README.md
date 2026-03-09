# AyoSalat — Islamic Prayer Companion App

[![Flutter](https://img.shields.io/badge/Flutter-3.11+-blue.svg)](https://flutter.dev)
[![Riverpod](https://img.shields.io/badge/Riverpod-2.6+-green.svg)](https://riverpod.dev)

**AyoSalat** adalah aplikasi mobile berbasis Flutter yang membantu umat Muslim menjalankan ibadah harian secara lebih teratur dan khusyuk.

## ✨ Fitur Utama

### MVP (Phase 1)
- ✅ Waktu sholat 5 waktu akurat berdasarkan lokasi GPS
- ✅ Countdown realtime ke waktu sholat berikutnya
- ✅ Notifikasi adzan dan pengingat sholat
- ✅ Kompas kiblat dengan sensor orientasi
- ✅ Tema Light/Dark mode
- ✅ Bottom navigation 5 tab

### Coming Soon
- 📅 Jadwal sholat mingguan/bulanan
- 🌙 Ramadan mode + jadwal imsak/buka puasa
- 📖 Koleksi doa harian + dzikir counter
- 📍 Peta masjid terdekat
- ☁️ Integrasi cuaca

## 🏗️ Arsitektur

```
lib/
├── app/                    # App shell, routing
├── core/                   # Constants, themes, utils, extensions
├── data/                   # Models, repositories, services
├── features/               # Feature modules
│   ├── home/
│   ├── schedule/
│   ├── qibla/
│   ├── dua/
│   └── settings/
└── shared/                 # Reusable widgets
```

**Tech Stack:**
- State Management: Riverpod
- Routing: go_router
- Prayer Calculation: adhan_dart
- Storage: Hive + shared_preferences
- Location: geolocator + geocoding
- Notifications: flutter_local_notifications
- Qibla: flutter_qiblah

## 🚀 Getting Started

### Prerequisites
- Flutter SDK >= 3.11.1
- Dart SDK >= 3.11.1
- Android Studio / Xcode (untuk development)

### Installation

1. Clone repository
```bash
git clone https://github.com/hammamaja/ayosalat.git
cd ayosalat
```

2. Install dependencies
```bash
flutter pub get
```

3. Run the app
```bash
flutter run
```

## 📱 Supported Platforms

- ✅ Android 6.0+ (API 23+)
- ✅ iOS 12.0+
- 🔜 Web (planned)

## 🎨 Design System

- **Material Design 3**
- **Color Palette:**
  - Primary: Islamic Green (`#1A6B4A`)
  - Secondary: Gold Accent (`#C9A84C`)
  - Ramadan: Purple Night (`#6B3FA0`)

## 📄 License

MIT License - see [LICENSE](LICENSE) file

## 👨‍💻 Author

**hammamaja** - [GitHub](https://github.com/hammamaja)

---

**Roadmap & PRD:** Lihat [ROADMAP.md](ROADMAP.md) untuk detail fase pengembangan.

