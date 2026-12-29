import 'package:flutter/material.dart';
import 'home/home_screen.dart';
import 'menu/menu_screen.dart';
import 'profil/profil_screen.dart';
import 'reservasi/buat_reservasi_screen.dart';
import 'reservasi/reservasi_saya_screen.dart';

class MainShell extends StatefulWidget {
  static final tab = ValueNotifier<int>(0);
  final int initialIndex;

  const MainShell({super.key, this.initialIndex = 0});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  @override
  void initState() {
    super.initState();
    MainShell.tab.value = widget.initialIndex;
    MainShell.tab.addListener(_refresh);
  }

  @override
  void dispose() {
    MainShell.tab.removeListener(_refresh);
    super.dispose();
  }

  void _refresh() => setState(() {});
  void _pindah(int i) => MainShell.tab.value = i;

  @override
  Widget build(BuildContext context) {
    final index = MainShell.tab.value;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        top: index != 0, // header Beranda sampai ke status bar
        bottom: false,
        child: IndexedStack(
          index: index,
          children: [
            HomeScreen(onNavigateTab: _pindah),
            const MenuScreen(),
            const ReservasiSayaScreen(),
            ProfilScreen(onNavigateTab: _pindah),
          ],
        ),
      ),
      bottomNavigationBar: _navBar(index),
    );
  }

  Widget _navBar(int index) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 20),
          decoration: const BoxDecoration(
            color: Color(0xFF4A1619),
            borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 68,
              child: Material(
                color: Colors.transparent,
                child: Row(
                  children: [
                    _item(0, Icons.home_rounded, 'Beranda', index),
                    _item(1, Icons.restaurant_menu_rounded, 'Menu', index),
                    const SizedBox(width: 76),
                    _item(2, Icons.confirmation_number_outlined, 'Reservasi',
                        index),
                    _item(3, Icons.person_outline_rounded, 'Profil', index),
                  ],
                ),
              ),
            ),
          ),
        ),
        FloatingActionButton.large(
          heroTag: 'tambah',
          elevation: 3,
          backgroundColor: const Color(0xFF8E2A2A),
          foregroundColor: Colors.white,
          shape: const CircleBorder(
            side: BorderSide(color: Color(0xFFE9C27A), width: 3),
          ),
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const BuatReservasiScreen()),
          ),
          child: const Icon(Icons.add_rounded, size: 34),
        ),
      ],
    );
  }

  Widget _item(int i, IconData icon, String label, int aktif) {
    final warna = i == aktif ? const Color(0xFFE9C27A) : Colors.white70;
    return Expanded(
      child: InkWell(
        onTap: () => _pindah(i),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: warna),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(color: warna, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}