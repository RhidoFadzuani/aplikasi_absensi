import 'package:flutter/material.dart';

class DaftarTempatPKLWidget extends StatefulWidget {
  final VoidCallback? onTap;
  const DaftarTempatPKLWidget({super.key, this.onTap});

  @override
  State<DaftarTempatPKLWidget> createState() => _DaftarTempatPKLWidgetState();
}

class _DaftarTempatPKLWidgetState extends State<DaftarTempatPKLWidget> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Daftar Tempat PKL',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),

            _mainTile(
              context,
              'Dinas Pendidikan Kab. Subang',
              trailing: Icon(
                _expanded ? Icons.expand_less : Icons.expand_more,
                color: Colors.grey[700],
              ),
              onTap: () {
                setState(() {
                  _expanded = !_expanded;
                });
              },
            ),
            if (_expanded) ...[
              _subItem(context, 'Aly Rhido Fazuani'),
              _subItem(context, 'Siswa 1'),
              _subItem(context, 'Siswi 2'),
            ],

            _mainTile(context, 'SMK Negeri 1 Subang'),
            _mainTile(context, 'Universitas Subang'),
            _mainTile(context, 'Dinas Perpajakan'),
            _mainTile(context, 'Dinas Kepemudaan dan Olahraga'),
            _mainTile(context, 'Dinas Kependudukan dan catatan Sipil'),
            _mainTile(context, 'Dinas Kepemudaan dan Olahraga'),

            // Spacer agar tombol selalu di bawah
            const SizedBox(height: 18),

            // ===== Tambah Tempat PKL Button =====
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.add, color: Color.fromARGB(255, 208, 255, 1)),
                label: const Text(
                  'Tambah Tempat PKL',
                  style: TextStyle(
                      color: Color.fromARGB(255, 255, 251, 0), fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () => _showTambahTempatDialog(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mainTile(BuildContext context, String title,
      {Widget? trailing, VoidCallback? onTap}) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        trailing: trailing ??
            const Icon(
              Icons.chevron_right,
              color: Colors.black54,
            ),
        tileColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: Colors.black12),
        ),
        onTap: onTap,
      ),
    );
  }

  Widget _subItem(BuildContext context, String title) {
    return Container(
      margin: const EdgeInsets.only(top: 2, bottom: 2),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
        title: Text(
          title,
          style: const TextStyle(
              color: Color.fromARGB(221, 255, 255, 255),
              fontWeight: FontWeight.w400,
              fontSize: 15),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: Color.fromARGB(255, 255, 255, 255),
          size: 20,
        ),
        tileColor: const Color.fromARGB(255, 0, 0, 0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        onTap: () {
          if (title == 'Aly Rhido Fazuani') {
            if (widget.onTap != null) {
              widget.onTap!();
            }
          }
        },
      ),
    );
  }

  // ==== MODAL TAMBAH TEMPAT PKL ====
  void _showTambahTempatDialog(BuildContext context) {
    final namaTempatController = TextEditingController();
    final alamatController = TextEditingController();
    final kontakController = TextEditingController();
    final deskripsiController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color.fromARGB(255, 255, 255, 255),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16)),
          title: const Text(
            "Tambah Tempat PKL",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: namaTempatController,
                  decoration: const InputDecoration(
                    labelText: 'Nama Tempat',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: alamatController,
                  decoration: const InputDecoration(
                    labelText: 'Alamat',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: kontakController,
                  decoration: const InputDecoration(
                    labelText: 'Kontak',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: deskripsiController,
                  decoration: const InputDecoration(
                    labelText: 'Deskripsi',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 2,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text("Batal"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black),
              onPressed: () {
                Navigator.of(context).pop();
                // Bisa tambahkan snackbar atau proses lanjut di sini
              },
              child: const Text(
                "Simpan",
                style: TextStyle(
                    color: Color.fromARGB(255, 175, 219, 14), fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }
}
