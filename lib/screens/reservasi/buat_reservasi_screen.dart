import 'dart:async';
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

  const BuatReservasiScreen({super.key, this.initialArea});

  @override
  State<BuatReservasiScreen> createState() => _BuatReservasiScreenState();
}

class _BuatReservasiScreenState extends State<BuatReservasiScreen> {
  late DateTime _selectedDate;
  String _selectedJam = '19:00';
  int _jumlahTamu = 4;
  final _catatanController = TextEditingController();
  Timer? _timer;

  // 7 hari ke depan, dihitung dari waktu sekarang
  List<DateTime> get _dates {
    final now = DateTime.now();
    return List.generate(7, (i) => DateTime(now.year, now.month, now.day + i));
  }

  bool _lewat(DateTime tgl, String jam) {
    final p = jam.split(':');
    final waktu = DateTime(
        tgl.year, tgl.month, tgl.day, int.parse(p[0]), int.parse(p[1]));
    return !waktu.isAfter(DateTime.now());
  }

  // Pastikan tanggal dan jam yang dipilih belum lewat
  void _sinkron() {
    final dates = _dates;
    if (_selectedDate.isBefore(dates.first)) _selectedDate = dates.first;
    if (ApiService.jamTersedia.every((j) => _lewat(_selectedDate, j))) {
      _selectedDate = dates[1];
    }
    if (_lewat(_selectedDate, _selectedJam)) {
      _selectedJam = ApiService.jamTersedia
          .firstWhere((j) => !_lewat(_selectedDate, j));
    }
  }

  @override
  void initState() {
    super.initState();
    _selectedDate = _dates.first;
    _sinkron();
    _timer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => setState(_sinkron),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _catatanController.dispose();
    super.dispose();
  }

  void _lanjutPilihMeja() {
    if (_lewat(_selectedDate, _selectedJam)) {
      setState(_sinkron);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Jam tadi sudah lewat, cek lagi ya.')),
      );
      return;
    }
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

  Widget _judul(String teks) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(
          teks,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 14.5,
            fontWeight: FontWeight.w800,
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            const ReservationStepHeader(title: 'Buat Reservasi', step: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                children: [
                  _judul('Jumlah Pengunjung'),
                  JumlahTamuStepper(
                    jumlahTamu: _jumlahTamu,
                    onChanged: (v) => setState(() => _jumlahTamu = v),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _judul('Pilih Tanggal'),
                      Text(
                        formatBulanTahun(_selectedDate),
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12.5,
                        ),
                      ),
                    ],
                  ),
                  TanggalPicker(
                    dates: _dates,
                    selectedDate: _selectedDate,
                    onSelected: (d) => setState(() {
                      _selectedDate = d;
                      _sinkron();
                    }),
                  ),
                  const SizedBox(height: 20),
                  _judul('Jam Kedatangan'),
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    crossAxisCount: 3,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 2.35,
                    children: [
                      for (final jam in ApiService.jamTersedia)
                        IgnorePointer(
                          ignoring: _lewat(_selectedDate, jam),
                          child: Opacity(
                            opacity: _lewat(_selectedDate, jam) ? 0.35 : 1,
                            child: JamChip(
                              jam: jam,
                              selected: jam == _selectedJam,
                              onTap: () => setState(() => _selectedJam = jam),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Meja ditahan selama 15 menit setelah jam kedatangan.',
                    style: TextStyle(
                        color: AppColors.textMuted, fontSize: 11.5),
                  ),
                  const SizedBox(height: 20),
                  _judul('Catatan Khusus (Opsional)'),
                  TextField(
                    controller: _catatanController,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      hintText: 'Contoh: Kursi bayi atau perayaan ulang tahun',
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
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