import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class JumlahTamuStepper extends StatelessWidget {
  final int jumlahTamu;
  final int minTamu;
  final int maxTamu;
  final ValueChanged<int> onChanged;

  const JumlahTamuStepper({
    super.key,
    required this.jumlahTamu,
    this.minTamu = 1,
    this.maxTamu = 12,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final canDecrement = jumlahTamu > minTamu;
    final canIncrement = jumlahTamu < maxTamu;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppColors.surfaceMuted,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.people_outline_rounded,
              color: AppColors.primary,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Total Tamu',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 1),
                Text(
                  'Maksimal 12 tamu',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ),
          _CircleStepButton(
            icon: Icons.remove_rounded,
            filled: false,
            enabled: canDecrement,
            onTap: canDecrement ? () => onChanged(jumlahTamu - 1) : null,
          ),
          SizedBox(
            width: 36,
            child: Text(
              '$jumlahTamu',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          _CircleStepButton(
            icon: Icons.add_rounded,
            filled: true,
            enabled: canIncrement,
            onTap: canIncrement ? () => onChanged(jumlahTamu + 1) : null,
          ),
        ],
      ),
    );
  }
}

class _CircleStepButton extends StatelessWidget {
  final IconData icon;
  final bool filled;
  final bool enabled;
  final VoidCallback? onTap;

  const _CircleStepButton({
    required this.icon,
    required this.filled,
    required this.enabled,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = filled
        ? (enabled ? AppColors.primary : AppColors.primary.withValues(alpha: 0.4))
        : AppColors.surfaceMuted;
    final fgColor = filled
        ? Colors.white
        : (enabled ? AppColors.textPrimary : AppColors.textMuted);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: bgColor,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 17, color: fgColor),
      ),
    );
  }
}
