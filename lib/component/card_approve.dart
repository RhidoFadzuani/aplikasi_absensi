import 'package:flutter/material.dart';

class ApprovalKehadiranCard extends StatelessWidget {
  final String imageUrl;
  final String nama;
  final String kelas;
  final String tanggalLahir;
  final String nomor;
  final VoidCallback? onApprove;
  final VoidCallback? onReject;

  const ApprovalKehadiranCard({
    super.key,
    this.imageUrl = 'https://randomuser.me/api/portraits/men/1.jpg',
    required this.nama,
    required this.kelas,
    required this.tanggalLahir,
    required this.nomor,
    this.onApprove,
    this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color.fromARGB(255, 255, 255, 255),
      // margin: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    imageUrl,
                    width: 85,
                    height: 110,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Nama  : $nama", style: const TextStyle( fontSize: 14)),
                      const SizedBox(height: 2),
                      Text("Kelas    : $kelas", style: const TextStyle(fontSize: 14)),
                      const SizedBox(height: 2),
                      Text("Tanggal Lahir : $tanggalLahir", style: const TextStyle(fontSize: 14)),
                      const SizedBox(height: 2),
                      Text("Nomor : $nomor", style: const TextStyle(fontSize: 14)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  "Approval Kehadiran",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                // Approve Button
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFD600),
                      foregroundColor: Colors.black,
                      minimumSize: const Size(0, 44),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: onApprove,
                    child: const Text(
                      "Approve",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                // Reject Button
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF111829),
                      foregroundColor: Colors.white,
                      minimumSize: const Size(0, 44),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: onReject,
                    child: const Text(
                      "Reject",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
