import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pab_pertemuan_3/halaman_dua.dart'; // Untuk import GetX

class HalamanSatu extends StatelessWidget {
  final String pesan;

  const HalamanSatu({super.key, required this.pesan});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Halaman 1'), backgroundColor: Colors.amber),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text(pesan),
            ElevatedButton(
              onPressed: () {
                Get.to(HalamanDua());
              },
              child: Text('Get to = Halaman 2'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Get.back();
              },
              child: Text('Get back = Halaman Sebelumnya'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Get.off(HalamanDua());
              },
              child: Text(
                'Get off = Ganti ke Halaman 2 dan Menghapus Halaman 1',
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Get.offAll(HalamanDua());
              },
              child: Text(
                'Get off All = Menghapus semua halaman sebelumnya',
              ),
            ),
          ],
        ),
      ),
    );
  }
}