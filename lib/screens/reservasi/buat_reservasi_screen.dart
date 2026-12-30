import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/format_rupiah.dart';
import '../../models/meja.dart';
import '../../services/api_service.dart';
import '../../widgets/jam_chip.dart';
import '../../widgets/jumlah_tamu_stepper.dart';
import '../../widgets/tanggal_picker.dart';
import 'pilih_meja_screen.dart';

const _maroon = Color(0xFF7D2529);
const _maroonGelap = Color(0xFF33070C);
const _emas = Color(0xFFE9C27A);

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

  void _lanjut() {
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

  @override
  Widget build(BuildContext context) {
    final user = ApiService.instance.user;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: const Color(0xFFFAF8F8),
        body: Column(
          children: [
            _header(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
                children: [
                  _kartu(
                    Icons.person_outline_rounded,
                    'Pelanggan',
                    'Data pemesan & jumlah tamu',
                    [
                      _baris(Icons.person_outline_rounded, user.nama),
                      const SizedBox(height: 12),
                      _baris(Icons.phone_outlined, user.nomorWhatsApp),
                      const SizedBox(height: 12),
                      JumlahTamuStepper(
                        jumlahTamu: _jumlahTamu,
                        onChanged: (v) => setState(() => _jumlahTamu = v),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  _kartu(
                    Icons.event_seat_outlined,
                    'Waktu Kedatangan',
                    formatTanggalLengkap(_selectedDate),
                    [
                      TanggalPicker(
                        dates: _dates,
                        selectedDate: _selectedDate,
                        onSelected: (d) => setState(() {
                          _selectedDate = d;
                          _sinkron();
                        }),
                      ),
                      const SizedBox(height: 14),
                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        crossAxisCount: 3,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 2.2,
                        children: [
                          for (final jam in ApiService.jamTersedia)
                            IgnorePointer(
                              ignoring: _lewat(_selectedDate, jam),
                              child: Opacity(
                                opacity:
                                    _lewat(_selectedDate, jam) ? 0.35 : 1,
                                child: JamChip(
                                  jam: jam,
                                  selected: jam == _selectedJam,
                                  onTap: () =>
                                      setState(() => _selectedJam = jam),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Meja ditahan 15 menit setelah jam kedatangan.',
                        style: TextStyle(
                            color: AppColors.textMuted, fontSize: 11.5),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  _kartu(
                    Icons.edit_note_rounded,
                    'Catatan Khusus',
                    'Opsional',
                    [
                      TextField(
                        controller: _catatanController,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          hintText: 'Contoh: kursi bayi, ulang tahun',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            _tombolBawah(),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Container(
      padding: EdgeInsets.fromLTRB(
          8, MediaQuery.paddingOf(context).top + 12, 20, 30),
      decoration: const BoxDecoration(
        gradient: LinearGradient(colors: [Color(0xFF8A1F2D), _maroonGelap]),
        borderRadius:
            BorderRadius.vertical(bottom: Radius.elliptical(220, 30)),
        boxShadow: [BoxShadow(color: _emas, offset: Offset(0, 1.5))],
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          ),
          const SizedBox(width: 6),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Buat Reservasi',
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'serif',
                  fontSize: 23,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'Langkah 1 dari 3',
                style: TextStyle(color: _emas, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _kartu(
      IconData icon, String judul, String sub, List<Widget> isi) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: const Color(0xFFF1E6E6)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x147D2529),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [_maroon, Color(0xFF4A0F15)],
                  ),
                ),
                child: Icon(icon, color: _emas),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      judul,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontFamily: 'serif',
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      sub,
                      style: const TextStyle(
                          color: AppColors.textSecondary, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            height: 1,
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [_emas, Colors.white]),
            ),
          ),
          const SizedBox(height: 16),
          ...isi,
        ],
      ),
    );
  }

  Widget _baris(IconData icon, String teks) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, color: _maroon),
          const SizedBox(width: 14),
          Expanded(child: Text(teks)),
        ],
      ),
    );
  }

  Widget _tombolBawah() {
    final bentuk = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
    );
    return Container(
      color: Colors.white,
      padding: EdgeInsets.fromLTRB(
          18, 14, 18, 14 + MediaQuery.paddingOf(context).bottom),
      child: Row(
        children: [
          SizedBox(
            height: 56,
            width: 110,
            child: OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: OutlinedButton.styleFrom(
                foregroundColor: _maroon,
                side: const BorderSide(color: AppColors.border),
                shape: bentuk,
              ),
              child: const Text('Batal'),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: SizedBox(
              height: 56,
              child: FilledButton.icon(
                onPressed: _lanjut,
                style: FilledButton.styleFrom(
                  backgroundColor: _maroon,
                  shape: bentuk,
                ),
                icon: const Icon(Icons.arrow_forward_rounded),
                label: const Text('Lanjut Pilih Meja'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}