import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/format_rupiah.dart';
import '../../models/meja.dart';
import '../../services/api_service.dart';
import '../../widgets/app_header.dart';
import '../../widgets/meja_card.dart';
import '../../widgets/primary_button.dart';
import 'pilih_menu_screen.dart';

class PilihMejaScreen extends StatefulWidget {
  final DateTime tanggal;
  final String jam;
  final int jumlahTamu;
  final String catatan;
  final AreaMeja? initialArea;

  const PilihMejaScreen({
    super.key,
    required this.tanggal,
    required this.jam,
    required this.jumlahTamu,
    required this.catatan,
    this.initialArea,
  });

  @override
  State<PilihMejaScreen> createState() => _PilihMejaScreenState();
}

class _PilihMejaScreenState extends State<PilihMejaScreen> {
  late AreaMeja _selectedArea;
  Meja? _selectedMeja;

  @override
  void initState() {
    super.initState();
    _selectedArea = widget.initialArea ??
        (widget.jumlahTamu > 6 ? AreaMeja.privat : AreaMeja.taman);

    final areaTables = ApiService.instance.mejaByArea(_selectedArea);
    final exactMatch = areaTables.where(
      (m) => m.kode == 'T-04' && !m.isTerisi && m.kapasitas >= widget.jumlahTamu,
    );
    if (exactMatch.isNotEmpty) {
      _selectedMeja = exactMatch.first;
    } else {
      final firstValid = areaTables.where(
        (m) => !m.isTerisi && m.kapasitas >= widget.jumlahTamu,
      );
      if (firstValid.isNotEmpty) {
        _selectedMeja = firstValid.first;
      }
    }
  }

  void _onSelectArea(AreaMeja area) {
    setState(() {
      _selectedArea = area;
      final tables = ApiService.instance.mejaByArea(area);
      if (_selectedMeja?.area != area) {
        final available = tables.where(
          (m) => !m.isTerisi && m.kapasitas >= widget.jumlahTamu,
        );
        _selectedMeja = available.isNotEmpty ? available.first : null;
      }
    });
  }

  void _lanjutPilihMenu() {
    final meja = _selectedMeja;
    if (meja == null) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PilihMenuScreen(
          tanggal: widget.tanggal,
          jam: widget.jam,
          jumlahTamu: widget.jumlahTamu,
          meja: meja,
          catatan: widget.catatan,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tables = ApiService.instance.mejaByArea(_selectedArea);
    final availableCount = tables.where((m) => !m.isTerisi).length;
    final gridTables = tables.where((m) => !m.isWide).toList();
    final wideTables = tables.where((m) => m.isWide).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const ReservationStepHeader(
              title: 'Pilih Meja',
              step: 2,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Summary bar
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
                            Icons.calendar_today_outlined,
                            size: 15,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              '${formatTanggalPendek(widget.tanggal)} • ${widget.jam} WIB • ${widget.jumlahTamu} Tamu',
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => Navigator.of(context).pop(),
                            child: const Text(
                              'Ubah',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    SegmentedTabs(
                      labels: AreaMeja.values.map((a) => a.tabLabel).toList(),
                      selectedIndex: AreaMeja.values.indexOf(_selectedArea),
                      onChanged: (idx) => _onSelectArea(AreaMeja.values[idx]),
                    ),
                    const SizedBox(height: 12),
                    // Legend
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _LegendItem(
                          color: AppColors.surface,
                          borderColor: AppColors.border,
                          label: 'Tersedia',
                        ),
                        _LegendItem(
                          color: AppColors.primary,
                          borderColor: AppColors.primary,
                          label: 'Dipilih',
                        ),
                        _LegendItem(
                          color: AppColors.border,
                          borderColor: AppColors.border,
                          label: 'Terisi',
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Area Floorplan Card
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceMuted.withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _selectedArea.headerLabel,
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.5,
                                ),
                              ),
                              Text(
                                '$availableCount meja tersedia',
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          if (gridTables.isNotEmpty)
                            GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: gridTables.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 10,
                                crossAxisSpacing: 10,
                                childAspectRatio: 1.75,
                              ),
                              itemBuilder: (context, index) {
                                final meja = gridTables[index];
                                final tooSmall =
                                    meja.kapasitas < widget.jumlahTamu;
                                return MejaCard(
                                  meja: meja,
                                  selected: _selectedMeja?.id == meja.id,
                                  disabled: tooSmall,
                                  onTap: () =>
                                      setState(() => _selectedMeja = meja),
                                );
                              },
                            ),
                          for (final meja in wideTables) ...[
                            if (gridTables.isNotEmpty ||
                                wideTables.indexOf(meja) > 0)
                              const SizedBox(height: 10),
                            SizedBox(
                              width: double.infinity,
                              height: 70,
                              child: MejaCard(
                                meja: meja,
                                selected: _selectedMeja?.id == meja.id,
                                disabled: meja.kapasitas < widget.jumlahTamu,
                                onTap: () =>
                                    setState(() => _selectedMeja = meja),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Bottom Summary & CTA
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
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Meja Dipilih',
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 11.5,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _selectedMeja != null
                                  ? 'Meja ${_selectedMeja!.kode} • ${_selectedMeja!.area.namaLengkap}'
                                  : 'Pilih meja yang sesuai kapasitas',
                              style: const TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (_selectedMeja != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceMuted,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${_selectedMeja!.kapasitas} Kursi',
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  PrimaryButton(
                    label: 'Lanjut Pilih Menu',
                    trailingIcon: Icons.arrow_forward_rounded,
                    onPressed: _selectedMeja != null ? _lanjutPilihMenu : null,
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

class _LegendItem extends StatelessWidget {
  final Color color;
  final Color borderColor;
  final String label;

  const _LegendItem({
    required this.color,
    required this.borderColor,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 11,
          height: 11,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(color: borderColor),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
