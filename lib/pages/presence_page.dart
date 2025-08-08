// lib/screens/map_schedule_screen.dart

// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';

class MapScheduleScreen extends StatefulWidget {
  const MapScheduleScreen({super.key});

  @override
  _MapScheduleScreenState createState() => _MapScheduleScreenState();
}

class _MapScheduleScreenState extends State<MapScheduleScreen> {
  GoogleMapController? _mapController;  // simpan controller di sini
  LatLng? _currentLatLng;

  @override
  void initState() {
    super.initState();
    _determinePosition();
  }

  Future<void> _determinePosition() async {
  // 1) Pastikan Location Service aktif
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    // Arahkan user ke settings, atau tampilkan dialog
    await Geolocator.openLocationSettings();
    return Future.error('Location services are disabled.');
  }

  // 2) Cek / minta permission
  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      return Future.error('Location permissions are denied');
    }
  }
  if (permission == LocationPermission.deniedForever) {
    return Future.error(
      'Location permissions are permanently denied, cannot request permissions.');
  }

  // 3) Ambil posisi di dalam try/catch
  try {
    Position pos = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.best,
    );
    final newLatLng = LatLng(pos.latitude, pos.longitude);

    // 4) Update state
    setState(() {
      _currentLatLng = newLatLng;
    });

    // 5) Animate camera kalau controller sudah siap
    if (_mapController != null) {
      _mapController!
        .animateCamera(CameraUpdate.newLatLngZoom(newLatLng, 15));
    }
  } catch (e) {
    // Tangani error runtime (misal timeout, permission revoke)
    debugPrint('Error getting location: $e');
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1) Peta
          if (_currentLatLng != null)
            GoogleMap(
              initialCameraPosition: CameraPosition(
                target: _currentLatLng!,
                zoom: 15,
              ),
              circles: {
                Circle(
                  circleId: const CircleId('current_circle'),
                  center: _currentLatLng!,
                  radius: 1000,
                  fillColor: const Color.fromARGB(255, 135, 159, 179),
                  strokeColor: Colors.blue,
                  strokeWidth: 2,
                )
              },
              markers: {
                Marker(
                  markerId: const MarkerId('current_marker'),
                  position: _currentLatLng!,
                )
              },
              myLocationEnabled: true,
              myLocationButtonEnabled: true,
              onMapCreated: (GoogleMapController controller) {
                _mapController = controller;
                // kalau posisi sudah ada, langsung atur camera
                if (_currentLatLng != null) {
                  controller.animateCamera(
                    CameraUpdate.newLatLngZoom(_currentLatLng!, 15),
                  );
                }
              },
            )
          else
            const Center(child: CircularProgressIndicator()),

          // 2) Card di bawah (sama seperti sebelumnya)...
        ],
      ),
    );
  }
}
