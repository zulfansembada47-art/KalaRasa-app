import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../models/reservasi.dart';
import '../../services/api_service.dart';
import '../../widgets/app_header.dart';
import '../../widgets/reservasi_card.dart';
import '../../widgets/skeleton_box.dart';
import '../../widgets/sticky_header_delegate.dart';
import 'reservasi_berhasil_screen.dart';

class ReservasiSayaScreen extends StatefulWidget {
  const ReservasiSayaScreen({super.key});

  @override
  State<ReservasiSayaScreen> createState() => _ReservasiSayaScreenState();
}

class _ReservasiSayaScreenState extends State<ReservasiSayaScreen> {
  int _selectedTab = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadInitial();
  }

  Future<void> _loadInitial() async {
    await Future.delayed(const Duration(milliseconds: 700));
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _onRefresh() async {
    setState(() => _isLoading = true);
    await ApiService.instance.muatUlangData();
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  Future<bool?> _tampilkanDialogBatal(
    BuildContext context,
    Reservasi reservasi,
  ) {
    return showDialog<bool>(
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
  }

  Future<void> _konfirmasiBatalkan(
    BuildContext context,
    Reservasi reservasi,
  ) async {
    final confirmed = await _tampilkanDialogBatal(context, reservasi);
    if (confirmed == true && context.mounted) {
      _batalkanDenganUndo(context, reservasi);
    }
  }

  void _batalkanDenganUndo(BuildContext context, Reservasi reservasi) {
    final previousStatus = reservasi.status;
    ApiService.instance.batalkanReservasi(reservasi.id);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Reservasi ${reservasi.kodeBooking} dibatalkan.'),
          behavior: SnackBarBehavior.floating,
          action: SnackBarAction(
            label: 'Urungkan',
            textColor: const Color(0xFFFFD6C2),
            onPressed: () {
              ApiService.instance.ubahStatusReservasi(
                reservasi.id,
                previousStatus,
              );
            },
          ),
        ),
      );
  }

  void _hapusRiwayatDenganUndo(BuildContext context, Reservasi reservasi) {
    final removedIndex = ApiService.instance.hapusReservasi(reservasi.id);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Riwayat ${reservasi.kodeBooking} dihapus.'),
          behavior: SnackBarBehavior.floating,
          action: SnackBarAction(
            label: 'Urungkan',
            textColor: const Color(0xFFFFD6C2),
            onPressed: () {
              if (removedIndex != -1) {
                ApiService.instance.sisipkanReservasi(removedIndex, reservasi);
              }
            },
          ),
        ),
      );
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
              child: RefreshIndicator(
                color: AppColors.primary,
                backgroundColor: AppColors.surface,
                onRefresh: _onRefresh,
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
                        child: Text(
                          _selectedTab == 0
                              ? 'Geser kartu ke kiri untuk membatalkan reservasi aktif.'
                              : 'Geser kartu ke kiri untuk menghapus riwayat kunjungan.',
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12.5,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ),
                    // Sticky Header
                    SliverPersistentHeader(
                      pinned: true,
                      delegate: StickyHeaderDelegate(
                        height: 102,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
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
                              const SizedBox(height: 10),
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
                      ),
                    ),
                    if (_isLoading)
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(16, 10, 16, 92),
                        sliver: SliverList.separated(
                          itemCount: 3,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 12),
                          itemBuilder: (_, _) => const ReservasiCardSkeleton(),
                        ),
                      )
                    else if (activeList.isEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(24, 24, 24, 92),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.confirmation_number_outlined,
                                  size: 42,
                                  color: AppColors.textMuted
                                      .withValues(alpha: 0.6),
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
                        ),
                      )
                    else
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(16, 10, 16, 92),
                        sliver: SliverList.separated(
                          itemCount: activeList.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final item = activeList[index];
                            final isAktif = item.status.isAktif;
                            return Dismissible(
                              key: ValueKey('dismiss-${item.id}'),
                              direction: DismissDirection.endToStart,
                              confirmDismiss: (_) async {
                                if (isAktif) {
                                  return _tampilkanDialogBatal(context, item);
                                }
                                return true;
                              },
                              onDismissed: (_) {
                                if (isAktif) {
                                  _batalkanDenganUndo(context, item);
                                } else {
                                  _hapusRiwayatDenganUndo(context, item);
                                }
                              },
                              background: Container(
                                alignment: Alignment.centerRight,
                                padding: const EdgeInsets.only(right: 20),
                                decoration: BoxDecoration(
                                  color: AppColors.dangerText,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      isAktif
                                          ? Icons.cancel_outlined
                                          : Icons.delete_outline_rounded,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      isAktif ? 'Batalkan' : 'Hapus',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              child: ReservasiCard(
                                reservasi: item,
                                onBatalkan: isAktif
                                    ? () => _konfirmasiBatalkan(context, item)
                                    : null,
                                onLihatTiket: () => _bukaTiket(context, item),
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
