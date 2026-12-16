import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../models/meja.dart';

class MejaCard extends StatelessWidget {
  final Meja meja;
  final bool selected;
  final bool disabled;
  final VoidCallback? onTap;

  const MejaCard({
    super.key,
    required this.meja,
    required this.selected,
    this.disabled = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isUnavailable = meja.isTerisi || disabled;
    final bgColor = selected
        ? AppColors.primary
        : (isUnavailable ? AppColors.surfaceMuted : AppColors.surface);
    final borderColor = selected
        ? AppColors.primary
        : (isUnavailable ? AppColors.divider : AppColors.border);

    return InkWell(
      onTap: isUnavailable ? null : onTap,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: borderColor,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    meja.kode,
                    style: TextStyle(
                      color: selected
                          ? Colors.white
                          : (isUnavailable
                              ? AppColors.textMuted
                              : AppColors.textPrimary),
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                if (selected)
                  const Icon(
                    Icons.check_circle_rounded,
                    color: Colors.white,
                    size: 16,
                  )
                else if (meja.isTerisi)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.border,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'Terisi',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 9.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              meja.deskripsiSingkat,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: selected
                    ? Colors.white.withValues(alpha: 0.9)
                    : (isUnavailable
                        ? AppColors.textMuted
                        : AppColors.textSecondary),
                fontSize: 11.5,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
