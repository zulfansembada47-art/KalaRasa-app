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

  @override
  Widget build(BuildContext context) {
    final isPickerMode = quantity != null && onQuantityChanged != null;
    final qty = quantity ?? 0;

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
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: isPickerMode ? 58 : 72,
            height: isPickerMode ? 58 : 72,
            decoration: BoxDecoration(
              color: AppColors.imagePlaceholder,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              item.kategori == KategoriMenu.makanan
                  ? Icons.dinner_dining_rounded
                  : Icons.local_cafe_rounded,
              color: AppColors.primary.withValues(alpha: 0.45),
              size: isPickerMode ? 24 : 28,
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
                    if (isPickerMode)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _QtyButton(
                            icon: Icons.remove_rounded,
                            filled: false,
                            enabled: qty > 0,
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
                            enabled: true,
                            onTap: () => onQuantityChanged!(qty + 1),
                          ),
                        ],
                      ),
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
  final bool enabled;
  final VoidCallback? onTap;

  const _QtyButton({
    required this.icon,
    required this.filled,
    required this.enabled,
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
              : (enabled ? AppColors.textPrimary : AppColors.textMuted),
        ),
      ),
    );
  }
}
