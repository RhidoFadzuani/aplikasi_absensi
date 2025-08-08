import 'package:aplikasi_absensi/appbar/timecard.dart';
import 'package:aplikasi_absensi/models/model_intern_place.dart';
import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:aplikasi_absensi/controllers/auth_controller.dart';
import 'package:aplikasi_absensi/component/card_kehadiran.dart';
import 'package:aplikasi_absensi/component/card_schedule.dart';
import 'package:aplikasi_absensi/component/card_listplace.dart';
import 'package:aplikasi_absensi/component/card_setschedule.dart';
import 'package:intl/intl.dart';
// import 'package:timezone/data/latest.dart' as tz;
// import 'package:timezone/timezone.dart' as tz;
// import 'package:aplikasi_absensi/pages/history_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final LoginController controller = Get.put(LoginController());

  List<InternPlace> internPlace = [];

  @override
  void initState() {
    super.initState();
    fetchInternPlace().then((value) {
      setState(() {
        internPlace = value;
      });
    });
  }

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
          child: SingleChildScrollView(
            child: Column(
              // children:
              //     internPlace.map((place) {
              //       return Text(
              //         place.name,
              //         style: TextStyle(
              //           fontSize: 20,
              //           fontWeight: FontWeight.bold,
              //           color: Colors.black,
              //         ),
              //       );
              //     }).toList(),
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

                  // Card List Tempat PKL,
                  DaftarTempatPKLWidget(
                    onTap: () {
                      Get.toNamed('/Approve');
                    },
                  ),

                  // Card Kehadiran
                  RecordKehadiranCard(
                    datangTime: '07:00',
                    pulangTime: '17:00',
                    onRekam: () {
                      Get.toNamed('/presence');
                    },
                  ),

                  const SizedBox(height: 16),
                  const PKLScheduleCard(datangTime: '07:00', pulangTime: '17:00'),
                  const CardSetschedule(datangTime: '07:00', pulangTime: '17:00'),
                  // const SizedBox(height: 16),

                ],
            ),
          ),
        ),
      ),
    );
  }
}
