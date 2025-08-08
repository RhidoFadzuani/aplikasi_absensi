// lib/widgets/history_widget.dart

import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:google_fonts/google_fonts.dart';

/// A reusable widget that displays attendance history with stats and a list.
class HistoryWidget extends StatelessWidget {
  /// List of attendance records to display.
  final List<AttendanceRecord> records;

  const HistoryWidget({super.key, required this.records});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
   
        _StatsCard(records: records),
        const SizedBox(height: 16),
        Expanded(child: _HistoryList(records: records)),
      ],
    );
  }
}

/// Private widget for displaying attendance statistics as a pie chart.
class _StatsCard extends StatelessWidget {
  final List<AttendanceRecord> records;

  const _StatsCard({required this.records});

  @override
  Widget build(BuildContext context) {
    // Count statuses
    final hadir = records.where((r) => r.status == AttendanceStatus.Hadir).length;
    final tidakHadir = records.where((r) => r.status == AttendanceStatus.TidakHadir).length;
    final terlambat = records.where((r) => r.status == AttendanceStatus.Terlambat).length;
    final total = hadir + tidakHadir + terlambat;

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: SizedBox(
        height: 120,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          child: Row(
            children: [
              SizedBox(
                width: 80,
                height: 80,
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 2,
                    centerSpaceRadius: 20,
                    sections: [
                      PieChartSectionData(
                        value: hadir.toDouble(),
                        radius: 24,
                        color: Colors.blue,
                        title: '', // hilangkan angka
                      ),
                      PieChartSectionData(
                        value: tidakHadir.toDouble(),
                        radius: 24,
                        color: Colors.red,
                        title: '',
                      ),
                      PieChartSectionData(
                        value: terlambat.toDouble(),
                        radius: 24,
                        color: Colors.orange,
                        title: '',
                      ),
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
                    _LegendItem(color: Colors.blue, label: 'Hadir', count: hadir),
                    _LegendItem(color: Colors.red, label: 'Tidak Hadir', count: tidakHadir),
                    _LegendItem(color: Colors.orange, label: 'Terlambat', count: terlambat),
                  ],
                ),
              ),
              Text(
                'Total:\n$total Hari',
                textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Legend row with color box and label.
class _LegendItem extends StatelessWidget {
  final Color color;
  final String label;
  final int count;

  const _LegendItem({required this.color, required this.label, required this.count});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Container(width: 12, height: 12, color: color),
          const SizedBox(width: 6),
          Text(
            '$label: $count', // tampilkan jumlah di sebelah kotak
            style: GoogleFonts.plusJakartaSans(fontSize: 14),
          ),
        ],
      ),
    );
  }
}

/// Private widget for displaying the list of attendance records.
class _HistoryList extends StatelessWidget {
  final List<AttendanceRecord> records;

  const _HistoryList({required this.records});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: records.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final r = records[index];
        return Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      r.dateLabel,
                      style: GoogleFonts.plusJakartaSans(
                          fontWeight: FontWeight.w600),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        // ignore: deprecated_member_use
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
                Text('Jam Masuk - \${r.checkIn}',
                    style: GoogleFonts.plusJakartaSans(fontSize: 13)),
                Text('Jl. Arief Rahman Hakim Nomor 01',
                    style: GoogleFonts.plusJakartaSans(
                        fontSize: 11, color: Colors.grey[600]!)),
                const SizedBox(height: 4),
                Text('Jam Pulang - \${r.checkOut}',
                    style: GoogleFonts.plusJakartaSans(fontSize: 13)),
                Text('Jl. Arief Rahman Hakim Nomor 01',
                    style: GoogleFonts.plusJakartaSans(
                        fontSize: 11, color: Colors.grey[600]!)),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ==== Models and Extensions ====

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
