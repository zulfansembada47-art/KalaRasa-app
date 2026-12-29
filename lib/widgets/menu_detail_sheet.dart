import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/utils/format_rupiah.dart';
import '../models/menu_item.dart';
import '../screens/reservasi/buat_reservasi_screen.dart';
import 'primary_button.dart';
import 'status_badge.dart';

Future<void> showMenuDetailSheet(BuildContext context, MenuItem item) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _MenuDetailSheet(item: item),
  );
}

class _MenuDetailSheet extends StatelessWidget {
  final MenuItem item;

  const _MenuDetailSheet({required this.item});

  @override
  Widget build(BuildContext context) {
    final isMakanan = item.kategori == KategoriMenu.makanan;

    return DraggableScrollableSheet(
      initialChildSize: 0.54,
      minChildSize: 0.36,
      maxChildSize: 0.88,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 10),
              // Drag handle
              Container(
                width: 42,
                height: 4.5,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                  children: [
                    Container(
                      height: 170,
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
                              isMakanan
                                  ? Icons.dinner_dining_rounded
                                  : Icons.local_cafe_rounded,
                              size: 56,
                              color: AppColors.primary.withValues(alpha: 0.38),
                            ),
                          ),
                          Positioned(
                            top: 12,
                            left: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.surface.withValues(alpha: 0.92),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                isMakanan ? 'Makanan' : 'Minuman',
                                style: const TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          if (item.isFavorit)
                            Positioned(
                              top: 12,
                              right: 12,
                              child: StatusBadge.hijau('Favorit'),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            item.nama,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.3,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          formatRupiah(item.harga),
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      item.deskripsi,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13.5,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceMuted,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Catatan Penyajian',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 6),
                          _SheetMetaRow(
                            icon: Icons.timer_outlined,
                            text: 'Estimasi siap saji 15 - 20 menit',
                          ),
                          SizedBox(height: 6),
                          _SheetMetaRow(
                            icon: Icons.receipt_long_outlined,
                            text: 'Harga belum termasuk pajak layanan 10%',
                          ),
                          SizedBox(height: 6),
                          _SheetMetaRow(
                            icon: Icons.eco_outlined,
                            text: 'Disiapkan segar menggunakan bahan lokal',
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),
                    PrimaryButton(
                      label: 'Pesan Meja Sekarang',
                      leadingIcon: Icons.calendar_today_outlined,
                      onPressed: () {
                        Navigator.of(context).pop();
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const BuatReservasiScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SheetMetaRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _SheetMetaRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 15, color: AppColors.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
}
