import 'package:aplikasi_absensi/appbar/navbar.dart';
import 'package:get/get.dart';
import 'package:aplikasi_absensi/Pages/dashboard_page.dart';
import 'package:aplikasi_absensi/pages/history_page.dart';
import 'package:aplikasi_absensi/pages/approve_page.dart';
import 'package:aplikasi_absensi/pages/login_page.dart';
import 'package:aplikasi_absensi/pages/profil_page.dart';
import 'package:aplikasi_absensi/pages/presence_page_test.dart';



final routes = [
    GetPage(
      name: '/',   
      page: () => RootScreen(),
    ),
    GetPage(
      name: '/presence',   
      page: () => PresenceScreen(),
    ),
    GetPage(
      name: '/Approve',   
      page: () => ApprovePage(),
    ),
    GetPage(
      name: '/dashboard',   
      page: () => HomeScreen(),
    ),
    GetPage(
      name: '/login',   
      page: () => LoginPage(),
    ),
    GetPage(
      name: '/Profile',   
      page: () => ProfileScreen(),
    ),
    GetPage(
      name: '/dashboard',   
      page: () => HistoryScreen(),
    ),
    GetPage(
      name: '/dashboard',   
      page: () => HomeScreen(),
    ),
    GetPage(
      name: '/dashboard',   
      page: () => HomeScreen(),
    ),
    GetPage(
      name: '/dashboard',   
      page: () => HomeScreen(),
    ),
    GetPage(
      name: '/dashboard',   
      page: () => HomeScreen(),
    ),
  ];

