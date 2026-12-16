import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/format_rupiah.dart';
import '../../models/meja.dart';
import '../../services/api_service.dart';
import '../../widgets/app_header.dart';
import '../../widgets/area_card.dart';
import '../../widgets/primary_button.dart';
import '../reservasi/buat_reservasi_screen.dart';

class HomeScreen extends StatelessWidget {
  final ValueChanged<int> onNavigateTab;

  const HomeScreen({
    super.key,
    required this.onNavigateTab,
  });

  void _openReservasi(BuildContext context, {AreaMeja? initialArea}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BuatReservasiScreen(initialArea: initialArea),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final menuAndalan = ApiService.instance.menuAndalan;

    return Column(
      children: [
        const AppHeader(),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hero Banner
                Container(
                  height: 148,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.imagePlaceholder,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Stack(
                    children: [
                      Center(
                        child: Icon(
                          Icons.deck_rounded,
                          size: 48,
                          color: AppColors.primary.withValues(alpha: 0.28),
                        ),
                      ),
                      Positioned(
                        right: 12,
                        bottom: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surface.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            'Terakota & Taman Terbuka',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Kala Rasa Senopati',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.star_rounded,
                            color: AppColors.starColor,
                            size: 15,
                          ),
                          SizedBox(width: 3),
                          Text(
                            '4.8',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Sajian Nusantara modern dengan bahan lokal pilihan, disajikan di ruang makan hangat berarsitektur terakota dan taman terbuka.',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 16),
                PrimaryButton(
                  label: 'Buat Reservasi Meja',
                  leadingIcon: Icons.calendar_today_outlined,
                  onPressed: () => _openReservasi(context),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Informasi Restoran',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Column(
                    children: [
                      _InfoRow(
                        icon: Icons.location_on_outlined,
                        title: 'Alamat',
                        value:
                            'Jl. Senopati No. 48, Kebayoran Baru, Jakarta Selatan',
                      ),
                      Divider(height: 1),
                      _InfoRow(
                        icon: Icons.access_time_rounded,
                        title: 'Jam Operasional',
                        value: 'Setiap Hari • 10:00 - 22:00 WIB',
                      ),
                      Divider(height: 1),
                      _InfoRow(
                        icon: Icons.phone_outlined,
                        title: 'Telepon Resepsionis',
                        value: '(021) 527-4810',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Pilihan Area Meja',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    AreaCard(
                      area: AreaMeja.indoor,
                      onTap: () => _openReservasi(
                        context,
                        initialArea: AreaMeja.indoor,
                      ),
                    ),
                    const SizedBox(width: 10),
                    AreaCard(
                      area: AreaMeja.taman,
                      onTap: () => _openReservasi(
                        context,
                        initialArea: AreaMeja.taman,
                      ),
                    ),
                    const SizedBox(width: 10),
                    AreaCard(
                      area: AreaMeja.privat,
                      onTap: () => _openReservasi(
                        context,
                        initialArea: AreaMeja.privat,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Menu Andalan',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => onNavigateTab(1),
                      child: const Text(
                        'Lihat Semua',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: List.generate(menuAndalan.length, (index) {
                    final item = menuAndalan[index];
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: index == 0 ? 10 : 0,
                        ),
                        child: InkWell(
                          onTap: () => onNavigateTab(1),
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: AppColors.border),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 92,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: AppColors.imagePlaceholder,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(
                                    index == 0
                                        ? Icons.dinner_dining_rounded
                                        : Icons.local_cafe_rounded,
                                    size: 32,
                                    color:
                                        AppColors.primary.withValues(alpha: 0.4),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  item.namaPendek,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: AppColors.textPrimary,
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  formatRupiah(item.harga),
                                  style: const TextStyle(
                                    color: AppColors.primary,
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: AppColors.surfaceMuted,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, color: AppColors.primary, size: 17),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
