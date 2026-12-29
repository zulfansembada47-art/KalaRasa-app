import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/format_rupiah.dart';
import '../../models/meja.dart';
import '../../services/api_service.dart';
import '../../widgets/area_card.dart';
import '../reservasi/buat_reservasi_screen.dart';

const _maroon = Color(0xFF7D2529);
const _maroonGelap = Color(0xFF4A1619);
const _emas = Color(0xFFE9C27A);

class HomeScreen extends StatelessWidget {
  final ValueChanged<int> onNavigateTab;

  const HomeScreen({super.key, required this.onNavigateTab});

  void _reservasi(BuildContext context, [AreaMeja? area]) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BuatReservasiScreen(initialArea: area),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final menu = ApiService.instance.menuAndalan;

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        _header(context),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _kartuReservasi(context),
              _judul('Informasi Restoran'),
              _kotak(
                Column(
                  children: [
                    _info(Icons.location_on_outlined, 'Alamat',
                        'Jl. P. Mangkubumi No.52, Gowongan, Kec. Jetis, Kota Yogyakarta, Daerah Istimewa Yogyakarta 55233'),
                    const Divider(),
                    _info(Icons.access_time_rounded, 'Jam Operasional',
                        'Setiap Hari • 10:00 - 22:00 WIB'),
                    const Divider(),
                    _info(Icons.phone_outlined, 'Telepon Resepsionis',
                        '(021) 527-4810'),
                    const Divider(),
                    _info(Icons.local_parking_rounded, 'Parkir',
                    'Parkir mobil dan motor, tersedia valet'),
                    const Divider(),
                    _info(Icons.wifi_rounded, 'Fasilitas',
                    'Wi-Fi gratis, musala, kursi bayi'),
                    const Divider(),
                    _info(Icons.payments_outlined, 'Pembayaran',
                    'Tunai, QRIS, kartu debit dan kredit'),
                  ],
                ),
              ),
              _judul('Pilihan Area Meja'),
              Row(
                children: [
                  for (final area in [
                    AreaMeja.indoor,
                    AreaMeja.taman,
                    AreaMeja.privat,
                  ]) ...[
                    AreaCard(area: area, onTap: () => _reservasi(context, area)),
                    if (area != AreaMeja.privat) const SizedBox(width: 10),
                  ],
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _judul('Menu Andalan'),
                  TextButton(
                    onPressed: () => onNavigateTab(1),
                    style: TextButton.styleFrom(foregroundColor: _maroon),
                    child: const Text('Lihat Semua'),
                  ),
                ],
              ),
              Row(
                children: [
                  for (var i = 0; i < menu.length; i++) ...[
                    if (i > 0) const SizedBox(width: 12),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => onNavigateTab(1),
                        child: _kotak(
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _foto(menu[i].id == 'm-1'
                                  ? 'iga.jpg'
                                  : 'kopi.jpg'),
                              Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      menu[i].namaPendek,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      formatRupiah(menu[i].harga),
                                      style: const TextStyle(
                                        color: _maroon,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _header(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/resto.jpg',
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const ColoredBox(color: _maroonGelap),
            ),
          ),
          const Positioned.fill(
            child: DecoratedBox(
            decoration: BoxDecoration(
            gradient: LinearGradient(
            begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        colors: [
            Color(0xF2140506), // merah kehitaman
            Color(0xCC4A1619), // marun gelap
            Color(0x997D2529), // marun, sama dengan kartu
        ],
        
          ),
        ),
      ),
    ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              24,
              MediaQuery.paddingOf(context).top + 16,
              14,
              28,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.restaurant_rounded, color: _emas, size: 28),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'Kala Rasa',
                        style: TextStyle(
                          color: _emas,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const Text(
                      'Buka Hari Ini',
                      style: TextStyle(
                        color: _emas,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    IconButton(
                      onPressed: () => onNavigateTab(3),
                      icon: const Icon(Icons.account_circle_outlined,
                          color: _emas, size: 30),
                    ),
                  ],
                ),
                const SizedBox(height: 40),
                AnimatedBuilder(
                  animation: ApiService.instance,
                  builder: (context, _) => Text(
                    'Halo, ${ApiService.instance.user.nama}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Mau makan apa hari ini?',
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _kartuReservasi(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          colors: [_maroon, _maroonGelap],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Expanded(
                child: Text(
                  'Kala Rasa Senopati',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Icon(Icons.star_rounded, color: _emas, size: 18),
              SizedBox(width: 4),
              Text('4.8', style: TextStyle(color: Colors.white)),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Sajian Nusantara modern di ruang hangat dan taman terbuka.',
            style: TextStyle(color: Colors.white70, height: 1.4),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton.icon(
              onPressed: () => _reservasi(context),
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: _maroon,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              icon: const Icon(Icons.calendar_today_outlined, size: 18),
              label: const Text(
                'Buat Reservasi Meja',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _kotak(Widget child) => Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 14,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: child,
      );

  Widget _foto(String nama) => Image.asset(
        'assets/images/$nama',
        height: 110,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => const SizedBox(
          height: 110,
          child: Center(child: Icon(Icons.restaurant_rounded, color: _maroon)),
        ),
      );

  Widget _judul(String teks) => Padding(
        padding: const EdgeInsets.only(top: 22, bottom: 10),
        child: Text(
          teks,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
        ),
      );

  Widget _info(IconData icon, String judul, String isi) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            Icon(icon, color: _maroon, size: 20),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(judul,
                      style: const TextStyle(
                          fontSize: 13, fontWeight: FontWeight.w700)),
                  Text(isi,
                      style: const TextStyle(
                          fontSize: 12, color: AppColors.textSecondary)),
                ],
              ),
            ),
          ],
        ),
      );
}