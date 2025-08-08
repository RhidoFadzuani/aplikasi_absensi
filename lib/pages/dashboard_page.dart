import 'package:aplikasi_absensi/appbar/timecard.dart';
import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:aplikasi_absensi/conttrolers/auth_controller.dart';
import 'package:aplikasi_absensi/component/card_kehadiran.dart';
import 'package:aplikasi_absensi/component/card_schedule.dart';
import 'package:intl/intl.dart';
// import 'package:timezone/data/latest.dart' as tz;
// import 'package:timezone/timezone.dart' as tz;
// import 'package:aplikasi_absensi/pages/history_page.dart';

class HomeScreen extends StatelessWidget {
  final LoginController controller = Get.put(LoginController());

  HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();
    DateFormat('EEEE, dd MMMM yyyy').format(now);
    DateFormat('kk:mm:ss').format(now);



    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFBFBFBFB),
        toolbarHeight: 75,
        title: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage('assets/logo.png'),
            ),
            SizedBox(width: 16),
            RichText(
              text: TextSpan(
                style: const TextStyle(fontSize: 18),
                children: [
                  const TextSpan(
                    text: 'Aly Rhido Fazuani\n',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const TextSpan(
                    text: 'XII – RPL 1',
                    style: TextStyle(
                      fontWeight: FontWeight.normal,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
           StreamBuilder<DateTime>(
                stream: Stream<DateTime>.periodic(
                  const Duration(seconds: 1),
                  (_) => DateTime.now(),
                ),
                builder: (context, snapshot) {
                  final now = snapshot.data ?? DateTime.now();
                  final formattedDate =
                      DateFormat('EEEE, dd MMMM yyyy').format(now);
                  final formattedTime = DateFormat('kk:mm:ss').format(now);

                  return TimeCard(
                    address:
                        'Jl. Arief Rahman Hakim Nomor 01, Cigadung',
                    date: formattedDate,
                    time: formattedTime,
                  );
                },
              ),
              const SizedBox(height: 16),
              RecordKehadiranCard(
                datangTime: '07:00',
                pulangTime: '17:00',
                onRekam: () {
                  controller.signOut();
                  Get.offAllNamed('/login');
                },
              ),

              const SizedBox(height: 16),
              const PKLScheduleCard(datangTime: '07:00', pulangTime: '17:00'),
              // const SizedBox(height: 16),
              
                // HistoryScreen(),
            
            ],
          ),
        ),
      ),
    );
  }
}
