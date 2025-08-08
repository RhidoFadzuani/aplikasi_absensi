// lib/screens/presence_screen.dart

// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:aplikasi_absensi/component/card_record.dart';
import 'package:get/get.dart';

class PresenceScreen extends StatefulWidget {
  const PresenceScreen({super.key});

  @override
  _PresenceScreenState createState() => _PresenceScreenState();
}

class _PresenceScreenState extends State<PresenceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( backgroundColor: Colors.white,),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Konten utama di sini, misal list atau info lainnya
            Expanded(
              child: Center(
                child: Text(
                  'Isi halaman atau data absensi di sini',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: CardRecord(
          datangTime: '07:00',
          pulangTime: '12:00',
          onRekam: () {
            Get.snackbar(
              'Rekam Kehadiran',
              'Kehadiran berhasil direkam',
              colorText: Colors.white,
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 2),
            );
            Get.offAllNamed('/');
            },
        ),
      ),
    );
  }
}
