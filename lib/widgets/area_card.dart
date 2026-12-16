import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../models/meja.dart';

class AreaCard extends StatelessWidget {
  final AreaMeja area;
  final VoidCallback? onTap;

  const AreaCard({
    super.key,
    required this.area,
    this.onTap,
  });

  IconData get _icon {
    switch (area) {
      case AreaMeja.indoor:
        return Icons.ac_unit_rounded;
      case AreaMeja.taman:
        return Icons.park_outlined;
      case AreaMeja.privat:
        return Icons.meeting_room_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.surfaceMuted,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(_icon, color: AppColors.primary, size: 18),
              ),
              const SizedBox(height: 8),
              Text(
                area.tabLabel,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                area.kapasitasLabel,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
