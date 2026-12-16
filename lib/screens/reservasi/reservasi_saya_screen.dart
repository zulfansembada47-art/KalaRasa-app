import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../models/reservasi.dart';
import '../../services/api_service.dart';
import '../../widgets/app_header.dart';
import '../../widgets/reservasi_card.dart';
import 'reservasi_berhasil_screen.dart';

class ReservasiSayaScreen extends StatefulWidget {
  const ReservasiSayaScreen({super.key});

  @override
  State<ReservasiSayaScreen> createState() => _ReservasiSayaScreenState();
}

class _ReservasiSayaScreenState extends State<ReservasiSayaScreen> {
  int _selectedTab = 0;

  Future<void> _konfirmasiBatalkan(
    BuildContext context,
    Reservasi reservasi,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Batalkan Reservasi?',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 17,
            fontWeight: FontWeight.w800,
          ),
        ),
        content: Text(
          'Reservasi dengan kode ${reservasi.kodeBooking} akan dibatalkan dan meja dilepas kembali.',
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 13,
            height: 1.4,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text(
              'Kembali',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.dangerText,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(9),
              ),
            ),
            child: const Text('Ya, Batalkan'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      ApiService.instance.batalkanReservasi(reservasi.id);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Reservasi ${reservasi.kodeBooking} dibatalkan.'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  void _bukaTiket(BuildContext context, Reservasi reservasi) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ReservasiBerhasilScreen(
          reservasi: reservasi,
          isNewBooking: false,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final api = ApiService.instance;

    return AnimatedBuilder(
      animation: api,
      builder: (context, _) {
        final aktif = api.reservasiAktif;
        final riwayat = api.riwayatReservasi;
        final activeList = _selectedTab == 0 ? aktif : riwayat;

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
                          'Reservasi Saya',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Pantau status reservasi aktif, kode booking, dan riwayat kunjungan.',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12.5,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 14),
                        SegmentedTabs(
                          labels: [
                            'Aktif (${aktif.length})',
                            'Riwayat (${riwayat.length})',
                          ],
                          selectedIndex: _selectedTab,
                          onChanged: (idx) =>
                              setState(() => _selectedTab = idx),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: activeList.isEmpty
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.confirmation_number_outlined,
                                    size: 42,
                                    color:
                                        AppColors.textMuted.withValues(alpha: 0.6),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    _selectedTab == 0
                                        ? 'Belum ada reservasi aktif'
                                        : 'Belum ada riwayat kunjungan',
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(16, 2, 16, 20),
                            itemCount: activeList.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final item = activeList[index];
                              return ReservasiCard(
                                reservasi: item,
                                onBatalkan: item.status.isAktif
                                    ? () => _konfirmasiBatalkan(context, item)
                                    : null,
                                onLihatTiket: () => _bukaTiket(context, item),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
