# pab_pertemuan_3

Project Flutter sederhana untuk praktikum PAB yang mengimplementasikan **navigasi antar halaman menggunakan GetX** serta pengiriman data antar page.

---

## Deskripsi Aplikasi

Aplikasi ini merupakan latihan penggunaan package **GetX** untuk navigasi dan manajemen routing pada Flutter tanpa menggunakan `Navigator.push()` atau `Navigator.pop()` secara manual.

Saat dijalankan, aplikasi akan menampilkan:

- Halaman Utama (HomePage)
- Tombol untuk berpindah ke Halaman 1
- Pengiriman parameter `pesan` dari HomePage ke Halaman 1
- Navigasi dari Halaman 1 ke Halaman 2
- Implementasi berbagai metode navigasi GetX:
  - `Get.to()`
  - `Get.back()`
  - `Get.off()`
  - `Get.offAll()`

Fokus utama project ini adalah memahami:

- Perbedaan `MaterialApp` dan `GetMaterialApp`
- Navigasi menggunakan GetX
- Pengiriman data antar halaman
- Manipulasi stack halaman dengan GetX

---

## Widget dan Package yang Digunakan

Project ini mendemonstrasikan penggunaan:

- `GetMaterialApp`
- `Scaffold`
- `AppBar`
- `ElevatedButton`
- `Column`
- `SizedBox`
- `Text`
- `Center`

Navigasi GetX:

- `Get.to()`
- `Get.back()`
- `Get.off()`
- `Get.offAll()`

### Dependency

Tambahkan pada `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  get: ^4.6.6
```

---

## Struktur Logika Program

### 1. main.dart

- Menggunakan `GetMaterialApp`
- Home awal diarahkan ke `HomePage`
- GetX digunakan sebagai pengganti `MaterialApp`

### 2. HomePage

- Menampilkan tombol navigasi ke Halaman 1
- Mengirim parameter:

```dart
Get.to(const HalamanSatu(
  pesan: "Halo Dari Home Page",
));
```

### 3. HalamanSatu

- Menerima parameter melalui constructor:

```dart
final String pesan;
```

- Menampilkan isi pesan
- Tombol navigasi:
  - `Get.to()` → Pindah ke Halaman 2
  - `Get.back()` → Kembali ke halaman sebelumnya
  - `Get.off()` → Menghapus halaman saat ini lalu pindah
  - `Get.offAll()` → Menghapus seluruh stack halaman

### 4. HalamanDua

- Tombol:
  - `Get.back()` → Kembali
  - `Get.offAll(HomePage())` → Menghapus semua halaman dan kembali ke Home

---

## Alur Navigasi

```
HomePage
   ↓ Get.to()
HalamanSatu
   ↓ Get.to()
HalamanDua
```

Contoh manipulasi stack:

- `Get.back()` → kembali satu halaman
- `Get.off()` → hapus halaman saat ini
- `Get.offAll()` → hapus semua halaman sebelumnya

---

## Cara Menjalankan Project

1. Clone repository ini:

```bash
git clone https://github.com/AryaWirawwn/pab_pertemuan_3.git
```

2. Masuk ke folder project:

```bash
cd pab_pertemuan_3
```

3. Install dependencies:

```bash
flutter pub get
```

4. Jalankan aplikasi:

```bash
flutter run
```

---
