import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../models/menu_item.dart';
import '../../services/api_service.dart';
import '../../widgets/app_header.dart';
import '../../widgets/menu_card.dart';
import '../../widgets/primary_button.dart';
import '../reservasi/buat_reservasi_screen.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  int _selectedKategori = 0;

  @override
  Widget build(BuildContext context) {
    final api = ApiService.instance;
    final makanan = api.menuByKategori(KategoriMenu.makanan);
    final minuman = api.menuByKategori(KategoriMenu.minuman);
    final activeList = _selectedKategori == 0 ? makanan : minuman;

    return Column(
      children: [
        const AppHeader(),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Daftar Menu',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 3),
                    const Text(
                      'Harga belum termasuk pajak layanan 10%.',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12.5,
                      ),
                    ),
                    const SizedBox(height: 14),
                    SegmentedTabs(
                      labels: [
                        'Makanan (${makanan.length})',
                        'Minuman (${minuman.length})',
                      ],
                      selectedIndex: _selectedKategori,
                      onChanged: (idx) {
                        setState(() => _selectedKategori = idx);
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 2, 16, 16),
                  itemCount: activeList.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    return MenuCard(item: activeList[index]);
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
                child: PrimaryButton(
                  label: 'Pesan Meja Sekarang',
                  leadingIcon: Icons.table_restaurant_outlined,
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const BuatReservasiScreen(),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
