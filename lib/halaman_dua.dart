import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pab_pertemuan_3/main.dart'; // Untuk import GetX

class HalamanDua extends StatelessWidget {
  const HalamanDua({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Halaman Dua'), backgroundColor: Colors.red),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            ElevatedButton(
              onPressed: () {
                Get.back();
              },
              child: Text('Get Back = Kembali'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Get.offAll(HomePage());
              },
              child: Text(
                'Get off All ke HomePage = Menghapus semua halaman sebelumnya',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
