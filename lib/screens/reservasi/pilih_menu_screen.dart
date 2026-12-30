import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/format_rupiah.dart';
import '../../models/meja.dart';
import '../../models/menu_item.dart';
import '../../models/reservasi.dart';
import '../../services/api_service.dart';
import '../../widgets/app_header.dart';
import '../../widgets/menu_card.dart';
import '../../widgets/primary_button.dart';
import 'reservasi_berhasil_screen.dart';
import 'pembayaran_screen.dart';

class PilihMenuScreen extends StatefulWidget {
  final DateTime tanggal;
  final String jam;
  final int jumlahTamu;
  final Meja meja;
  final String catatan;

  const PilihMenuScreen({
    super.key,
    required this.tanggal,
    required this.jam,
    required this.jumlahTamu,
    required this.meja,
    required this.catatan,
  });

  @override
  State<PilihMenuScreen> createState() => _PilihMenuScreenState();
}

class _PilihMenuScreenState extends State<PilihMenuScreen> {
  int _selectedKategori = 0;
  final Map<String, int> _quantities = {};

  int get _totalItems => _quantities.values.fold(0, (a, b) => a + b);

  int get _totalHarga {
    int sum = 0;
    for (final item in ApiService.instance.menuItems) {
      sum += item.harga * (_quantities[item.id] ?? 0);
    }
    return sum;
  }

  void _konfirmasi({bool lewatiMenu = false}) {
    final List<ItemPesanan> pesanan = lewatiMenu
        ? []
        : ApiService.instance.menuItems
            .where((m) => (_quantities[m.id] ?? 0) > 0)
            .map((m) => ItemPesanan(menu: m, jumlah: _quantities[m.id]!))
            .toList();
    final total = pesanan.fold(0, (s, i) => s + i.subtotal) +
        widget.meja.area.biaya;

    void simpan(int dibayar) {
      final reservasi = ApiService.instance.buatReservasi(
        tanggal: widget.tanggal,
        jam: widget.jam,
        jumlahTamu: widget.jumlahTamu,
        meja: widget.meja,
        catatan: widget.catatan,
        pesananMenu: pesanan,
        dibayar: dibayar,
      );
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) => ReservasiBerhasilScreen(reservasi: reservasi),
        ),
        (route) => route.isFirst,
      );
    }

    if (total == 0) {
      simpan(0); // tidak ada yang perlu dibayar
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PembayaranScreen(total: total, onBayar: simpan),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final api = ApiService.instance;
    final makanan = api.menuByKategori(KategoriMenu.makanan);
    final minuman = api.menuByKategori(KategoriMenu.minuman);
    final activeList = _selectedKategori == 0 ? makanan : minuman;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            ReservationStepHeader(
              title: 'Pilih Menu',
              step: 3,
              trailing: GestureDetector(
                onTap: () => _konfirmasi(lewatiMenu: true),
                child: const Text(
                  'Lewati',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.restaurant_rounded,
                          size: 15,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '${formatTanggalPendek(widget.tanggal)} • ${widget.jam} • Meja ${widget.meja.kode}',
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const Text(
                          'Opsional',
                          style: TextStyle(
                            color: AppColors.textMuted,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Pesan hidangan lebih awal agar langsung disiapkan saat Anda tiba, atau lewati untuk memesan di tempat.',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SegmentedTabs(
                    labels: const ['Makanan', 'Minuman'],
                    selectedIndex: _selectedKategori,
                    onChanged: (idx) => setState(() => _selectedKategori = idx),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                itemCount: activeList.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final item = activeList[index];
                  return MenuCard(
                    item: item,
                    showDescription: false,
                    quantity: _quantities[item.id] ?? 0,
                    onQuantityChanged: (qty) {
                      setState(() {
                        if (qty <= 0) {
                          _quantities.remove(item.id);
                        } else {
                          _quantities[item.id] = qty;
                        }
                      });
                    },
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(top: BorderSide(color: AppColors.divider)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Pesanan Menu Dipilih',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 11.5,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _totalItems > 0
                                ? '$_totalItems Item Menu + ruangan'
                                : 'Pesan di tempat',
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        formatRupiah(_totalHarga + widget.meja.area.biaya),
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  PrimaryButton(
                    label: 'Konfirmasi Reservasi',
                    onPressed: () => _konfirmasi(lewatiMenu: false),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
