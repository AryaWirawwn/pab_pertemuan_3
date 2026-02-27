import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pab_pertemuan_3/halaman_satu.dart'; // Untuk import GetX

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const GetMaterialApp(
      home: HomePage(),
    ); // Untuk menggunakan GetX wajib mengubah MaterialApp menjadi GetMaterialApp
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Utama'),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Get.to(const HalamanSatu(pesan: "Halo Dari Home Page",)); // Get.to digunakan untuk pindah ke suatu halaman dan disini pesan dari home page dikirim ke PageOne
          },
          child: const Text('Ke Halaman 1'),
        ),
      ),
    );
  }
}

