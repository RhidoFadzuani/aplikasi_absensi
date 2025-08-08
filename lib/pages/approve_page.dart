// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
// import 'package:aplikasi_absensi/component/card_schedule.dart';
import 'package:aplikasi_absensi/component/card_approve.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';


class ApprovePage extends StatelessWidget {
  // Contoh data riwayat
  final List<AttendanceRecord> records = [
    AttendanceRecord(
      dateLabel: 'Kamis, 07 Desember 2024',
      checkIn: '06:58',
      checkOut: '17:05',
      status: AttendanceStatus.Hadir,
    ),
    AttendanceRecord(
      dateLabel: 'Rabu, 06 Desember 2024',
      checkIn: '07:58',
      checkOut: '17:05',
      status: AttendanceStatus.Terlambat,
    ),
    AttendanceRecord(
      dateLabel: 'Selasa, 05 Desember 2024',
      checkIn: '07:17',
      checkOut: '17:00',
      status: AttendanceStatus.TidakHadir,
    ),
    // …
  ];

  ApprovePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // PKLScheduleCard(),  
              ApprovalKehadiranCard(
                nama: 'Aly Rhido Fazuani',
                kelas: 'XII RPL 1',
                tanggalLahir: '01 Januari 2006',
                nomor: '1234567890',
                onApprove: () {
                   Get.snackbar(
              'Approve Kehadiran',
              'Kehadiran berhasil direkam',
              colorText: Colors.white,
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 2),
            );
            Get.offAllNamed('/');
                },
                onReject: () {
                  // Aksi ketika tombol reject ditekan
                },
              ),  
              const SizedBox(height: 1),
              _buildStatsCard(),
                Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    vertical: 12, horizontal: 16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Riwayat Kehadiran',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
              // const SizedBox(height: 16),
              Expanded(child: _buildHistoryList()),
            ],
          ),
        ),
      ),
    );
  }

  


  Widget _buildStatsCard() {
  return Card(
    color: const Color.fromARGB(255, 255, 255, 255),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Judul di atas
          Text(
            'Statistik Kehadiran',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),

          // Konten pie chart + legend + teks
          Row(
            children: [
              SizedBox(
                width: 80,
                height: 80,
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 2,
                    centerSpaceRadius: 20,
                    sections: [
                      PieChartSectionData(value: 45, radius: 24, color: Colors.blue,title: ''),
                      PieChartSectionData(value:  3, radius: 24, color: Colors.red,title: ''),
                      PieChartSectionData(value:  2, radius: 24, color: Colors.orange,title: ''),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildLegend(Colors.blue, 'Hadir' ' : 45'),
                    _buildLegend(Colors.red, 'Tidak Hadir'' : 45'),
                    _buildLegend(Colors.orange, 'Terlambat'' : 45'),
                  ],
                ),
              ),
              Text(
                'Hari ke:\n45 Hari',
                textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
  

  Widget _buildLegend(Color color, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Container(width: 12, height: 12, color: color),
          const SizedBox(width: 6),
          Text(label, style: GoogleFonts.plusJakartaSans(fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildHistoryList() {
    return ListView.separated(
      
      itemCount: records.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final r = records[index];
        return Card(
          color: const Color.fromARGB(255, 255, 255, 255),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header tanggal + status
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(r.dateLabel,
                        style: GoogleFonts.plusJakartaSans(
                            fontWeight: FontWeight.w600)),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: r.status.color.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        r.status.label,
                        style: GoogleFonts.plusJakartaSans(
                            fontSize: 12, color: r.status.color),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Jam masuk
                Text('Jam Masuk - ${r.checkIn}',
                    style: GoogleFonts.plusJakartaSans(fontSize: 13)),
                Text('Jl. Arief rahman Hakim Nomor 01, Ciga…',
                    style: GoogleFonts.plusJakartaSans(
                        fontSize: 11, color: Colors.grey[600])),
                const SizedBox(height: 4),

                // Jam pulang
                Text('Jam Pulang - ${r.checkOut}',
                    style: GoogleFonts.plusJakartaSans(fontSize: 13)),
                Text('Jl. Arief rahman Hakim Nomor 01, Ciga…',
                    style: GoogleFonts.plusJakartaSans(
                        fontSize: 11, color: Colors.grey[600])),
                        
              ],
            ),
          ),
        );
        
      },
    );
  }
}

// ignore: constant_identifier_names
enum AttendanceStatus { Hadir, TidakHadir, Terlambat }

extension AttendanceStatusExtension on AttendanceStatus {
  String get label {
    switch (this) {
      case AttendanceStatus.Hadir:
        return 'Hadir';
      case AttendanceStatus.TidakHadir:
        return 'Tidak Hadir';
      case AttendanceStatus.Terlambat:
        return 'Terlambat';
    }
  }

  Color get color {
    switch (this) {
      case AttendanceStatus.Hadir:
        return Colors.blue;
      case AttendanceStatus.TidakHadir:
        return Colors.red;
      case AttendanceStatus.Terlambat:
        return Colors.orange;
    }
  }
}

class AttendanceRecord {
  final String dateLabel;
  final String checkIn;
  final String checkOut;
  final AttendanceStatus status;

  AttendanceRecord({
    required this.dateLabel,
    required this.checkIn,
    required this.checkOut,
    required this.status,
  });
}
