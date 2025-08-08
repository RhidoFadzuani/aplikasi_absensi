import 'package:aplikasi_absensi/router/page_route.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
// import 'package:intl/intl.dart';


Future<void> main() async {
  await Supabase.initialize(
    url: 'https://xxizlqmsvpgydouycunn.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inh4aXpscW1zdnBneWRvdXljdW5uIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTM2MzU4NjcsImV4cCI6MjA2OTIxMTg2N30.7sl-15u4ripIvXJptBTUbW9khbGpqaar08gV-oKbTRM',
  );

  
//  Intl.defaultLocale = 'id_ID';
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final account = Supabase.instance.client.auth.currentUser;

    return GetMaterialApp(
      
      title: 'Dashboard',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFBFBFBFB),
        textTheme: GoogleFonts.plusJakartaSansTextTheme(),
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      getPages: routes,
      // home: RootScreen(),
      routingCallback: (routing) {
        if ((routing?.current != "/login") && account == null) {
          // Get.offAllNamed("/login");
        }
      },
    );
  }
}

// void main() => runApp(MyApp());

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Presensi PKL',
//       theme: ThemeData(
//         // primarySwatch: Colors.blue,
//         scaffoldBackgroundColor: const Color.fromARGB(255, 252, 252, 252),
//        textTheme: GoogleFonts.plusJakartaSansTextTheme(),
//         // fontFamily: 'Playwrite Magyarország',
//       ),
//       // home: RootScreen(),
//       home: LoginPage(),
//     );
//   }
// }
