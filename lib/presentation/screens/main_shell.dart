import 'package:flutter/material.dart';
import '../widgets/app_bottom_nav.dart';
import 'dashboard/dashboard_screen.dart';
import 'analisis_rekap/analisis_rekap_screen.dart';
import 'ringkasan_tahunan/ringkasan_tahunan_screen.dart';
import 'catatan_bulanan/catatan_bulanan_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  final _screens = const [
    DashboardScreen(),
    AnalisisRekapScreen(),
    RingkasanTahunanScreen(),
    CatatanBulananScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
