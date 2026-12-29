import 'package:flutter/material.dart';
import '../../models/menu_item.dart';
import '../../services/api_service.dart';
import '../../widgets/menu_grid.dart';
import '../reservasi/buat_reservasi_screen.dart';

const _maroon = Color(0xFF7D2529);
const _maroonGelap = Color(0xFF24070A);
const _emas = Color(0xFFE9C27A);

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  KategoriMenu? _kategori; // null = semua

  @override
  Widget build(BuildContext context) {
    final daftar = ApiService.instance.menuItems
        .where((m) => _kategori == null || m.kategori == _kategori)
        .toList();

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(24, 30, 24, 28),
          decoration: const BoxDecoration(
            borderRadius:
                BorderRadius.vertical(bottom: Radius.circular(32)),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [_maroonGelap, _maroon],
            ),
          ),
          child: const Column(
            children: [
              Text(
                'KALA RASA SENOPATI',
                style: TextStyle(
                  color: _emas,
                  fontSize: 11,
                  letterSpacing: 4,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Daftar Menu',
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'serif',
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Harga belum termasuk pajak layanan 10%',
                style: TextStyle(color: Colors.white60, fontSize: 12),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
          child: Column(
            children: [
              Row(
                children: [
                  _tab('Semua', null),
                  _tab('Makanan', KategoriMenu.makanan),
                  _tab('Minuman', KategoriMenu.minuman),
                ],
              ),
              const SizedBox(height: 18),
              MenuGrid(items: daftar),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const BuatReservasiScreen(),
                    ),
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: _maroon,
                    shape: const StadiumBorder(),
                  ),
                  child: const Text(
                    'Pesan Meja Sekarang',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _tab(String label, KategoriMenu? kategori) {
    final aktif = _kategori == kategori;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _kategori = kategori),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(
                label,
                style: TextStyle(
                  color: aktif ? _maroon : Colors.black45,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 2.5,
              width: aktif ? 40 : 0,
              color: _maroon,
            ),
          ],
        ),
      ),
    );
  }
}