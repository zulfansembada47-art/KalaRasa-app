import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../models/reservasi.dart';

class StatusBadge extends StatelessWidget {
  final String label;
  final Color backgroundColor;
  final Color textColor;
  final IconData? icon;

  const StatusBadge({
    super.key,
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    this.icon,
  });

  factory StatusBadge.hijau(String label, {IconData? icon}) {
    return StatusBadge(
      label: label,
      backgroundColor: AppColors.successBg,
      textColor: AppColors.successText,
      icon: icon,
    );
  }

  factory StatusBadge.kuning(String label, {IconData? icon}) {
    return StatusBadge(
      label: label,
      backgroundColor: AppColors.warningBg,
      textColor: AppColors.warningText,
      icon: icon,
    );
  }

  factory StatusBadge.merah(String label, {IconData? icon}) {
    return StatusBadge(
      label: label,
      backgroundColor: AppColors.dangerBg,
      textColor: AppColors.dangerText,
      icon: icon,
    );
  }

  factory StatusBadge.dariReservasi(StatusReservasi status) {
    switch (status) {
      case StatusReservasi.terkonfirmasi:
        return StatusBadge.hijau(
          status.label,
          icon: Icons.check_circle_outline_rounded,
        );
      case StatusReservasi.menunggu:
        return StatusBadge.kuning(
          status.label,
          icon: Icons.schedule_rounded,
        );
      case StatusReservasi.selesai:
        return const StatusBadge(
          label: 'Selesai',
          backgroundColor: AppColors.surfaceMuted,
          textColor: AppColors.textSecondary,
          icon: Icons.task_alt_rounded,
        );
      case StatusReservasi.dibatalkan:
        return StatusBadge.merah(
          status.label,
          icon: Icons.cancel_outlined,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: textColor),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
