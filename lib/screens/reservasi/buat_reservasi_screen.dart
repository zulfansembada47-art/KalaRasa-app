import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/format_rupiah.dart';
import '../../models/meja.dart';
import '../../services/api_service.dart';
import '../../widgets/app_header.dart';
import '../../widgets/jam_chip.dart';
import '../../widgets/jumlah_tamu_stepper.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/tanggal_picker.dart';
import 'pilih_meja_screen.dart';

class BuatReservasiScreen extends StatefulWidget {
  final AreaMeja? initialArea;

  const BuatReservasiScreen({
    super.key,
    this.initialArea,
  });

  @override
  State<BuatReservasiScreen> createState() => _BuatReservasiScreenState();
}

class _BuatReservasiScreenState extends State<BuatReservasiScreen> {
  late final List<DateTime> _dates;
  late DateTime _selectedDate;
  int _jumlahTamu = 4;
  String _selectedJam = '19:00';
  final _catatanController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final start = DateTime(2026, 12, 10);
    _dates = List.generate(7, (i) => start.add(Duration(days: i)));
    _selectedDate = _dates[2]; // Sab, 12 Des 2026
  }

  @override
  void dispose() {
    _catatanController.dispose();
    super.dispose();
  }

  void _lanjutPilihMeja() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PilihMejaScreen(
          tanggal: _selectedDate,
          jam: _selectedJam,
          jumlahTamu: _jumlahTamu,
          catatan: _catatanController.text,
          initialArea: widget.initialArea,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const ReservationStepHeader(
              title: 'Buat Reservasi',
              step: 1,
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Jumlah Pengunjung',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    JumlahTamuStepper(
                      jumlahTamu: _jumlahTamu,
                      onChanged: (val) => setState(() => _jumlahTamu = val),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Pilih Tanggal',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 14.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          formatBulanTahun(_selectedDate),
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TanggalPicker(
                      dates: _dates,
                      selectedDate: _selectedDate,
                      onSelected: (date) =>
                          setState(() => _selectedDate = date),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Jam Kedatangan',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: ApiService.jamTersedia.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 2.35,
                      ),
                      itemBuilder: (context, index) {
                        final jam = ApiService.jamTersedia[index];
                        return JamChip(
                          jam: jam,
                          selected: jam == _selectedJam,
                          onTap: () => setState(() => _selectedJam = jam),
                        );
                      },
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Meja ditahan selama 15 menit setelah jam kedatangan.',
                      style: TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 11.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Catatan Khusus (Opsional)',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _catatanController,
                      maxLines: 2,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textPrimary,
                      ),
                      decoration: const InputDecoration(
                        hintText: 'Contoh: Kursi bayi atau perayaan ulang tahun',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
              decoration: const BoxDecoration(
                color: AppColors.background,
                border: Border(top: BorderSide(color: AppColors.divider)),
              ),
              child: PrimaryButton(
                label: 'Lanjut Pilih Meja',
                trailingIcon: Icons.arrow_forward_rounded,
                onPressed: _lanjutPilihMeja,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
