import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/utils/format_rupiah.dart';
import '../models/menu_item.dart';
import 'status_badge.dart';

class MenuCard extends StatelessWidget {
  final MenuItem item;
  final bool showDescription;
  final int? quantity;
  final ValueChanged<int>? onQuantityChanged;

  const MenuCard({
    super.key,
    required this.item,
    this.showDescription = true,
    this.quantity,
    this.onQuantityChanged,
  });

  static const _foto = {
    'm-1': 'iga',
    'm-2': 'soto',
    'm-3': 'nasi',
    'd-1': 'kopi',
    'd-2': 'wedang',
  };

  @override
  Widget build(BuildContext context) {
    final isPickerMode = quantity != null && onQuantityChanged != null;
    final qty = quantity ?? 0;
    final double ukuran = isPickerMode ? 58 : 72;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isPickerMode && qty > 0
              ? AppColors.primaryBorderSoft
              : AppColors.border,
        ),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              'assets/images/${_foto[item.id]}.jpg',
              width: ukuran,
              height: ukuran,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                width: ukuran,
                height: ukuran,
                color: AppColors.imagePlaceholder,
                child: Icon(
                  item.kategori == KategoriMenu.makanan
                      ? Icons.dinner_dining_rounded
                      : Icons.local_cafe_rounded,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.nama,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (showDescription) ...[
                  const SizedBox(height: 3),
                  Text(
                    item.deskripsi,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                      height: 1.35,
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      formatRupiah(item.harga),
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Spacer(),
                    if (!isPickerMode && item.isFavorit)
                      StatusBadge.hijau('Favorit'),
                    if (isPickerMode) ...[
                      _QtyButton(
                        icon: Icons.remove_rounded,
                        filled: false,
                        onTap: qty > 0
                            ? () => onQuantityChanged!(qty - 1)
                            : null,
                      ),
                      SizedBox(
                        width: 28,
                        child: Text(
                          '$qty',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      _QtyButton(
                        icon: Icons.add_rounded,
                        filled: true,
                        onTap: () => onQuantityChanged!(qty + 1),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  final IconData icon;
  final bool filled;
  final VoidCallback? onTap;

  const _QtyButton({
    required this.icon,
    required this.filled,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          color: filled ? AppColors.primary : AppColors.surfaceMuted,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 15,
          color: filled
              ? Colors.white
              : (onTap != null ? AppColors.textPrimary : AppColors.textMuted),
        ),
      ),
    );
  }
}