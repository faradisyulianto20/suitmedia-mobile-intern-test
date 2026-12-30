# Suitmedia Mobile Developer Intern Test

Aplikasi Flutter tiga layar: pengecekan palindrome, halaman sambutan, dan daftar user dari [reqres.in](https://reqres.in).

## Screenshot

| First Screen | Palindrome | Not Palindrome |
|---|---|---|
| <img src="docs/screenshots/1-first-screen.jpg" width="240"> | <img src="docs/screenshots/2-palindrome.jpg" width="240"> | <img src="docs/screenshots/3-not-palindrome.jpg" width="240"> |

| Second Screen | Third Screen | Selected User |
|---|---|---|
| <img src="docs/screenshots/4-second-screen.jpg" width="240"> | <img src="docs/screenshots/5-third-screen.jpg" width="240"> | <img src="docs/screenshots/6-selected-user.jpg" width="240"> |

| Error State |
|---|
| <img src="docs/screenshots/7-error-state.jpg" width="240"> |

## Fitur

**First Screen**
- Input nama dan kalimat.
- Tombol `CHECK` menampilkan dialog `isPalindrome` atau `not palindrome`. Spasi dan huruf besar/kecil diabaikan.
- Tombol `NEXT` menuju Second Screen.

**Second Screen**
- Menampilkan nama dari First Screen dan nama user yang dipilih.
- Tombol `Choose a User` menuju Third Screen.

**Third Screen**
- Daftar user berisi avatar, nama, dan email.
- Pull to refresh dan memuat halaman berikutnya saat scroll.
- Tampilan loading, data kosong, dan error dengan tombol coba lagi.
- Memilih user akan kembali ke Second Screen yang sama.

## Teknologi

- Flutter 3.47.2
- State management: [Provider](https://pub.dev/packages/provider)
- HTTP: [http](https://pub.dev/packages/http)
- Font Poppins (disertakan di aplikasi)

## Struktur

```
lib/
  main.dart
  models/      data dari API
  services/    request ke API
  providers/   state aplikasi
  screens/     tiga layar
  widgets/     widget yang dipakai ulang
  theme/       warna dan gaya
  utils/       logika palindrome
test/          unit test dan widget test
```

## Menjalankan

API key reqres.in tidak disertakan di repository. Buat key sendiri lewat dashboard [reqres.in](https://reqres.in).

1. Salin `.env.example` menjadi `.env`, lalu isi `REQRES_API_KEY`.
2. Jalankan:

```
flutter pub get
flutter run --dart-define-from-file=.env
```

Build APK release:

```
flutter build apk --release --dart-define-from-file=.env
```

## Test

```
flutter test
```
