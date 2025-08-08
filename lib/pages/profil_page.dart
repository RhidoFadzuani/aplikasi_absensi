import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:get/get.dart';
import 'package:aplikasi_absensi/models/model_profile.dart';



// ignore: must_be_immutable
class ProfileScreen extends StatefulWidget {
  final currentuser = Supabase.instance.client.auth.currentUser;
  final String avatarPath = 'assets/logo.png';
  final String name = 'Aly Rhido Fazuani';
  final String kelas = 'XII – RPL 1';
  final String tanggalLahir = '25/05/2002';
  final String nomorHp = '+62 81–214–189–789';
  late Future<Profile> futureProfile;

  ProfileScreen({super.key}); // Corrected constructor

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late Future<Profile> futureProfile;

  @override
  void initState() {
    super.initState();
    futureProfile = fetchProfile(); // Call fetchProfile here
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
              SizedBox(height: 20),
              CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage(widget.avatarPath),
              ),
              SizedBox(height: 16),
              Text(
                widget.name,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                widget.kelas,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: 32),

              Expanded(
                child: ListView(
                  children: [
                    _buildReadOnlyField(label: 'Username', value: widget.name),
                    SizedBox(height: 16),
                    _buildReadOnlyField(label: 'Kelas', value: widget.kelas),
                    SizedBox(height: 16),
                    _buildReadOnlyField(
                        label: 'Email',
                        value: widget.currentuser?.email ?? '-'),
                    SizedBox(height: 16),
                    _buildReadOnlyField(
                        label: 'Tanggal Lahir', value: widget.tanggalLahir),
                    SizedBox(height: 16),
                    _buildReadOnlyField(label: 'Nomor HP', value: widget.nomorHp),
                  ],
                ),
              ),

              // Tombol Logout
              SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => _confirmLogout(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'Logout',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: Text('Konfirmasi Logout'),
        content: Text('Apakah Anda yakin ingin logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(), // batal
            child: Text('Tidak'),
          ),
          TextButton(
            onPressed: () async {
              await Supabase.instance.client.auth.signOut();
              // ignore: use_build_context_synchronously
              Navigator.of(context).pop();            // tutup dialog
              Get.offAllNamed('/login');             // navigasi ke login
            },
            child: Text('Ya'),
          ),
        ],
      ),
    );
  }

  Widget _buildReadOnlyField({
    required String label,
    required String value,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.grey[800],
          ),
        ),
        SizedBox(height: 4),
        TextFormField(
          initialValue: value,
          readOnly: true,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey[100],
            contentPadding:
                EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
          ),
          style: GoogleFonts.plusJakartaSans(fontSize: 14),
        ),
      ],
    );
  }
}
