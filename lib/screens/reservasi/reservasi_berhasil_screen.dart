import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/format_rupiah.dart';
import '../../models/reservasi.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/status_badge.dart';
import '../main_shell.dart';

class ReservasiBerhasilScreen extends StatelessWidget {
  final Reservasi reservasi;
  final bool isNewBooking;

  const ReservasiBerhasilScreen({
    super.key,
    required this.reservasi,
    this.isNewBooking = true,
  });

  void _salinKode(BuildContext context) {
    Clipboard.setData(ClipboardData(text: reservasi.kodeBooking));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Kode booking ${reservasi.kodeBooking} disalin.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _goToMainTab(BuildContext context, int tabIndex) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => MainShell(initialIndex: tabIndex)),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
          child: Column(
            children: [
              if (!isNewBooking)
                Align(
                  alignment: Alignment.centerLeft,
                  child: InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Icon(
                        Icons.arrow_back_rounded,
                        size: 18,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 6),
              Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                  color: AppColors.successBg,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: AppColors.successText,
                  size: 28,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                isNewBooking ? 'Reservasi Berhasil' : 'Tiket Reservasi',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                ),
              ),
              const SizedBox(height: 6),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 18),
                child: Text(
                  'Tunjukkan kode booking di bawah ini kepada resepsionis saat tiba di Kala Rasa.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12.5,
                    height: 1.4,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Ticket Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'KODE BOOKING',
                          style: TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.7,
                          ),
                        ),
                        StatusBadge.dariReservasi(reservasi.status),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Text(
                          reservasi.kodeBooking,
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(width: 6),
                        InkWell(
                          onTap: () => _salinKode(context),
                          borderRadius: BorderRadius.circular(8),
                          child: const Padding(
                            padding: EdgeInsets.all(4),
                            child: Icon(
                              Icons.copy_rounded,
                              size: 16,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    // QR Code Graphic
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: CustomPaint(
                        size: const Size(116, 116),
                        painter: _TicketQrPainter(seed: reservasi.kodeBooking),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Divider(height: 1),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: _TicketDetailCell(
                            label: 'Tanggal',
                            value: formatTanggalLengkap(reservasi.tanggal),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _TicketDetailCell(
                            label: 'Jam Kedatangan',
                            value: '${reservasi.jam} WIB',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _TicketDetailCell(
                            label: 'Jumlah Tamu',
                            value: '${reservasi.jumlahTamu} Orang',
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _TicketDetailCell(
                            label: 'Meja & Area',
                            value:
                                '${reservasi.meja.kode} • ${reservasi.meja.area.tabLabel}',
                          ),
                        ),
                      ],
                    ),
                    if (reservasi.pesananMenu.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceMuted,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'PESANAN MENU (PRE-ORDER)',
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.4,
                                  ),
                                ),
                                Text(
                                  formatRupiah(reservasi.totalHargaMenu),
                                  style: const TextStyle(
                                    color: AppColors.textPrimary,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            ...reservasi.pesananMenu.map(
                              (item) => Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        '${item.jumlah}x ${item.menu.nama}',
                                        style: const TextStyle(
                                          color: AppColors.textSecondary,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      formatRupiah(item.subtotal),
                                      style: const TextStyle(
                                        color: AppColors.textPrimary,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    const Text('Biaya ruangan'),
                    Text(reservasi.meja.area.biayaLabel),
  ],
),
                    const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                    const Text(
                    'Total',
                    style: TextStyle(fontWeight: FontWeight.w800),
    ),
                    Text(
                      formatRupiah(reservasi.totalBayar),
                      style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF7D2529),
      ),
    ),
  ],
),
                    const SizedBox(height: 8),
                    Text('Sudah dibayar: ${formatRupiah(reservasi.dibayar)}'),
                    Text('Sisa di restoran: ${formatRupiah(reservasi.totalBayar - reservasi.dibayar)}'),
                    if (reservasi.catatan.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: _TicketDetailCell(
                          label: 'Catatan Khusus',
                          value: reservasi.catatan,
                        ),
                      ),
                    ],
                    const SizedBox(height: 14),
                    const Divider(height: 1),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Pemesan',
                              style: TextStyle(
                                color: AppColors.textMuted,
                                fontSize: 11,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              reservasi.namaPemesan,
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const Text(
                          'Kala Rasa Senopati',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              if (isNewBooking) ...[
                PrimaryButton(
                  label: 'Lihat Status & Riwayat',
                  onPressed: () => _goToMainTab(context, 2),
                ),
                const SizedBox(height: 10),
                PrimaryButton(
                  label: 'Kembali ke Beranda',
                  isOutlined: true,
                  onPressed: () => _goToMainTab(context, 0),
                ),
              ] else
                PrimaryButton(
                  label: 'Tutup Tiket',
                  isOutlined: true,
                  onPressed: () => Navigator.of(context).pop(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TicketDetailCell extends StatelessWidget {
  final String label;
  final String value;

  const _TicketDetailCell({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textMuted,
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _TicketQrPainter extends CustomPainter {
  final String seed;

  _TicketQrPainter({required this.seed});

  @override
  void paint(Canvas canvas, Size size) {
    const grid = 21;
    final cellSize = size.width / grid;
    final paint = Paint()..color = AppColors.textPrimary;

    bool isFinder(int r, int c) {
      return (r < 7 && c < 7) ||
          (r < 7 && c >= grid - 7) ||
          (r >= grid - 7 && c < 7);
    }

    void drawFinder(int startR, int startC) {
      for (int r = 0; r < 7; r++) {
        for (int c = 0; c < 7; c++) {
          final isOuter = r == 0 || r == 6 || c == 0 || c == 6;
          final isInner = r >= 2 && r <= 4 && c >= 2 && c <= 4;
          if (isOuter || isInner) {
            canvas.drawRect(
              Rect.fromLTWH(
                (startC + c) * cellSize,
                (startR + r) * cellSize,
                cellSize,
                cellSize,
              ),
              paint,
            );
          }
        }
      }
    }

    drawFinder(0, 0);
    drawFinder(0, grid - 7);
    drawFinder(grid - 7, 0);

    int hash = seed.codeUnits.fold(17, (acc, code) => acc * 31 + code);
    for (int r = 0; r < grid; r++) {
      for (int c = 0; c < grid; c++) {
        if (isFinder(r, c)) continue;
        hash = (hash * 1103515245 + 12345) & 0x7fffffff;
        if ((hash % 11) < 5) {
          canvas.drawRect(
            Rect.fromLTWH(c * cellSize, r * cellSize, cellSize, cellSize),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant _TicketQrPainter oldDelegate) =>
      oldDelegate.seed != seed;
}
