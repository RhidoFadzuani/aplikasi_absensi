import 'package:flutter/material.dart';

class TimeCard extends StatelessWidget {
  final String address;
  final String time;
  final String date;

  const TimeCard({
    super.key,
    this.address = 'Jl. Arief rahman Hakim Nomor 01, Cigad…',
    this.time = '08 : 40',
    this.date = 'Jumat, 08 Desember 2023',
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color.fromARGB(255, 255, 255, 255),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      // Buat card mengisi lebar parent:
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        // Biarkan column-nya expand vertikal kalau dibungkus Expanded:
        child: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Baris icon + alamat, rata tengah
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.location_on, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    address,
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Jam besar, rata tengah
            Text(
              time,
              style: const TextStyle(
                fontSize: 64,
                fontWeight: FontWeight.bold,
                height: 1,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 8),

            // Tanggal, rata tengah
            Text(
              date,
              style: const TextStyle(fontSize: 16, color: Colors.black54),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

