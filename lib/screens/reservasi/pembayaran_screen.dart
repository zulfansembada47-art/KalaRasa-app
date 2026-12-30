import 'package:flutter/material.dart';
import '../../core/utils/format_rupiah.dart';

const _maroon = Color(0xFF7D2529);

class PembayaranScreen extends StatefulWidget {
  final int total;
  final ValueChanged<int> onBayar;

  const PembayaranScreen({
    super.key,
    required this.total,
    required this.onBayar,
  });

  @override
  State<PembayaranScreen> createState() => _PembayaranScreenState();
}

class _PembayaranScreenState extends State<PembayaranScreen> {
  bool _dp = true;
  String _metode = 'QRIS';

  int get _bayar => _dp ? (widget.total / 2).ceil() : widget.total;

  Widget _pilihan(String judul, String isi, bool aktif, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: aktif ? _maroon : const Color(0xFFEAE3E3),
          width: aktif ? 2 : 1,
        ),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(
          aktif ? Icons.check_circle_rounded : Icons.circle_outlined,
          color: _maroon,
        ),
        title: Text(judul,
            style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(isi),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pembayaran'),
        backgroundColor: _maroon,
        foregroundColor: Colors.white,
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontFamily: 'serif',
          fontSize: 21,
          fontWeight: FontWeight.w700,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text('Total tagihan: ${formatRupiah(widget.total)}',
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 16),
          _pilihan('Bayar DP 50%', 'Sisanya dibayar di restoran', _dp,
              () => setState(() => _dp = true)),
          _pilihan('Bayar lunas', formatRupiah(widget.total), !_dp,
              () => setState(() => _dp = false)),
          const SizedBox(height: 14),
          const Text('Metode pembayaran',
              style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          for (final m in ['QRIS', 'Transfer Bank'])
            _pilihan(m, 'Simulasi', _metode == m,
                () => setState(() => _metode = m)),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: FilledButton(
            onPressed: () => widget.onBayar(_bayar),
            style: FilledButton.styleFrom(
              backgroundColor: _maroon,
              minimumSize: const Size.fromHeight(56),
            ),
            child: Text('Bayar ${formatRupiah(_bayar)} (simulasi)'),
          ),
        ),
      ),
    );
  }
}