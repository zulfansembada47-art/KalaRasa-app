import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_colors.dart';
import '../../core/utils/format_rupiah.dart';
import '../../models/meja.dart';
import '../../services/api_service.dart';
import 'pilih_menu_screen.dart';

const _maroon = Color(0xFF7D2529);
const _maroonGelap = Color(0xFF33070C);
const _emas = Color(0xFFE9C27A);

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
  late AreaMeja _area;
  Meja? _meja;

  bool _muat(Meja m) => !m.isTerisi && m.kapasitas >= widget.jumlahTamu;

  Meja? _pertama(AreaMeja area) {
    final cocok = ApiService.instance.mejaByArea(area).where(_muat);
    return cocok.isEmpty ? null : cocok.first;
  }

  @override
  void initState() {
    super.initState();
    _area = widget.initialArea ??
        (widget.jumlahTamu > 6 ? AreaMeja.privat : AreaMeja.taman);
    _meja = _pertama(_area);
  }

  void _lanjut() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PilihMenuScreen(
          tanggal: widget.tanggal,
          jam: widget.jam,
          jumlahTamu: widget.jumlahTamu,
          meja: _meja!,
          catatan: widget.catatan,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final daftar = ApiService.instance.mejaByArea(_area);
    final tersedia = daftar.where(_muat).length;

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
                  _ringkasan(),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      for (final a in AreaMeja.values) _tab(a),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: _dekorKartu(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _area.namaLengkap,
                          style: const TextStyle(
                            fontFamily: 'serif',
                            fontSize: 19,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          '$tersedia meja cocok untuk ${widget.jumlahTamu} tamu',
                          style: const TextStyle(
                              color: AppColors.textSecondary, fontSize: 12),
                        ),
                        const SizedBox(height: 14),
                        Container(
                          height: 1,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                                colors: [_emas, Colors.white]),
                          ),
                        ),
                        const SizedBox(height: 18),
                        LayoutBuilder(
                          builder: (_, c) => Wrap(
                            spacing: 14,
                            runSpacing: 14,
                            children: [
                              for (final m in daftar)
                                SizedBox(
                                  width: m.isWide
                                      ? c.maxWidth
                                      : (c.maxWidth - 14) / 2,
                                  child: _kartuMeja(m),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            _bawah(),
          ],
        ),
      ),
    );
  }

  BoxDecoration _dekorKartu() => BoxDecoration(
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
      );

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
                'Pilih Meja',
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'serif',
                  fontSize: 23,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'Langkah 2 dari 3',
                style: TextStyle(color: _emas, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _ringkasan() {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 8, 8, 8),
      decoration: _dekorKartu(),
      child: Row(
        children: [
          const Icon(Icons.calendar_today_outlined, color: _maroon, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '${formatTanggalPendek(widget.tanggal)} • ${widget.jam} WIB • ${widget.jumlahTamu} Tamu',
              style: const TextStyle(
                  fontSize: 12.5, fontWeight: FontWeight.w700),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            style: TextButton.styleFrom(foregroundColor: _maroon),
            child: const Text('Ubah'),
          ),
        ],
      ),
    );
  }

  Widget _tab(AreaMeja a) {
    final aktif = a == _area;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() {
          _area = a;
          _meja = _pertama(a);
        }),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 13),
          decoration: BoxDecoration(
            color: aktif ? _maroon : Colors.white,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: aktif ? _emas : AppColors.border),
          ),
          child: Text(
            '${a.tabLabel}\n${a.biayaLabel}',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: aktif ? Colors.white : AppColors.textPrimary,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }

  Widget _kartuMeja(Meja m) {
    final dipilih = _meja?.id == m.id;
    final bisa = _muat(m);

    return Opacity(
      opacity: bisa ? 1 : 0.4,
      child: GestureDetector(
        onTap: bisa ? () => setState(() => _meja = m) : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: dipilih ? _emas : AppColors.border,
              width: dipilih ? 2 : 1,
            ),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: dipilih
                  ? const [_maroon, _maroonGelap]
                  : const [Colors.white, Color(0xFFFBF5F5)],
            ),
            boxShadow: [
              BoxShadow(
                color: Color(dipilih ? 0x4D7D2529 : 0x0F000000),
                blurRadius: dipilih ? 18 : 8,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            children: [
              Icon(
                Icons.table_restaurant_rounded,
                size: 34,
                color: dipilih ? _emas : _maroon,
              ),
              const SizedBox(height: 8),
              Text(
                m.kode,
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: dipilih ? Colors.white : AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                m.isTerisi ? 'Terisi' : m.deskripsiSingkat,
                textAlign: TextAlign.center,
                maxLines: 2,
                style: TextStyle(
                  fontSize: 11,
                  color: dipilih ? Colors.white70 : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bawah() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.fromLTRB(
          18, 14, 18, 14 + MediaQuery.paddingOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _meja == null
                ? 'Belum ada meja yang cocok di area ini'
                : 'Meja ${_meja!.kode} • ${_meja!.area.namaLengkap} • ${_meja!.kapasitas} kursi',
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
          ),
          const SizedBox(height: 4),
          Text(
            'Biaya ruangan: ${_area.biayaLabel}',
            style: const TextStyle(
            color: _maroon,
            fontSize: 15,
            fontWeight: FontWeight.w800,
        ),
      ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: FilledButton.icon(
              onPressed: _meja == null ? null : _lanjut,
              style: FilledButton.styleFrom(
                backgroundColor: _maroon,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              icon: const Icon(Icons.arrow_forward_rounded),
              label: const Text('Lanjut Pilih Menu'),
            ),
          ),
        ],
      ),
    );
  }
}