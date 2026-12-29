import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/utils/format_rupiah.dart';
import '../models/menu_item.dart';

const _maroon = Color(0xFF7D2529);

const _foto = {
  // Makanan
  'm-1': 'iga',          // Iga Bakar Maranggi
  'm-2': 'soto',         // Soto Betawi Daging
  'm-3': 'nasi',         // Nasi Campur Nusantara
  'm-4': 'rawon',        // Rawon Buntut
  'm-5': 'rendang',      // Rendang Sapi Minang
  'm-6': 'betutu',       // Ayam Betutu Bali
  'm-7': 'bebek',        // Bebek Goreng Sambal Matah
  'm-8': 'sate_lilit',   // Sate Lilit Bali
  'm-9': 'sate_ayam',    // Sate Ayam Madura
  'm-10': 'gudeg',       // Gudeg Yogya
  'm-11': 'liwet',       // Nasi Liwet Solo
  'm-12': 'uduk',        // Nasi Uduk Betawi
  'm-13': 'taliwang',    // Ayam Taliwang
  'm-14': 'coto',        // Coto Makassar
  'm-15': 'pempek',      // Pempek Palembang
  'm-16': 'gado',        // Gado-Gado Jakarta
  'm-17': 'ikan_bakar',  // Ikan Bakar Jimbaran
  'm-18': 'papeda',      // Papeda Ikan Kuah Kuning
  'm-19': 'mie_aceh',    // Mie Aceh
  'm-20': 'konro',       // Konro Bakar Makassar
  // Minuman
  'd-1': 'kopi',         // Es Kopi Gula Aren
  'd-2': 'wedang',       // Wedang Rempah Kala
  'd-3': 'cendol',       // Es Cendol
  'd-4': 'dawet',        // Es Dawet Ayu
  'd-5': 'teler',        // Es Teler
  'd-6': 'doger',        // Es Doger
  'd-7': 'es_campur',    // Es Campur
  'd-8': 'kelapa',       // Es Kelapa Muda
  'd-9': 'bajigur',      // Bajigur
  'd-10': 'bandrek',     // Bandrek
  'd-11': 'uwuh',        // Wedang Uwuh
  'd-12': 'ronde',       // Wedang Ronde
  'd-13': 'pletok',      // Bir Pletok
  'd-14': 'kencur',      // Beras Kencur
  'd-15': 'talua',       // Teh Talua
};

// Contoh isi rasa, sesuaikan dengan masakan aslinya.
const _rasa = {
  'm-1': ('Manis gurih dengan aroma bakaran', ['Manis', 'Gurih', 'Pedas sedang']),
  'm-2': ('Kuah santan yang kaya rempah', ['Gurih', 'Creamy', 'Hangat']),
  'm-3': ('Perpaduan pedas, gurih, dan segar', ['Pedas', 'Gurih', 'Segar']),
  'd-1': ('Kopi lembut dengan manis gula aren', ['Manis', 'Creamy', 'Dingin']),
  'd-2': ('Hangat di badan dengan aroma jahe', ['Hangat', 'Rempah', 'Manis ringan']),
};

Widget _gambar(MenuItem item) {
  return Image.asset(
    'assets/images/${_foto[item.id]}.jpg',
    width: double.infinity,
    height: double.infinity,
    fit: BoxFit.cover,
    errorBuilder: (_, _, _) => const ColoredBox(
      color: Color(0xFFF0E6E6),
      child: Center(
        child: Icon(Icons.restaurant_rounded, color: _maroon, size: 40),
      ),
    ),
  );
}

class MenuGrid extends StatelessWidget {
  final List<MenuItem> items;

  const MenuGrid({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 8),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        mainAxisExtent: 250,
      ),
      itemBuilder: (_, i) => _Kartu3D(item: items[i]),
    );
  }
}

class _Kartu3D extends StatefulWidget {
  final MenuItem item;

  const _Kartu3D({required this.item});

  @override
  State<_Kartu3D> createState() => _Kartu3DState();
}

class _Kartu3DState extends State<_Kartu3D> {
  bool _tekan = false;

  void _setTekan(bool v) => setState(() => _tekan = v);

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return GestureDetector(
      onTapDown: (_) => _setTekan(true),
      onTapUp: (_) => _setTekan(false),
      onTapCancel: () => _setTekan(false),
      onTap: () => _bukaDetail(context, item),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 130),
        scale: _tekan ? 0.95 : 1,
        child: Container(
          padding: const EdgeInsets.all(1.4), // bingkai emas
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFF6E0A8),
                Color(0xFF7A5A28),
                Color(0xFFE9C27A),
              ],
            ),
            boxShadow: const [
              BoxShadow(
                color: Color(0x99000000),
                blurRadius: 18,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(21),
            child: Stack(
              fit: StackFit.expand,
              children: [
                _gambar(item),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: [0.35, 1],
                      colors: [Colors.transparent, Color(0xF5140708)],
                    ),
                  ),
                ),
                if (item.isFavorit)
                  const Positioned(
                    top: 10,
                    right: 10,
                    child: Icon(Icons.workspace_premium_rounded,
                        color: Color(0xFFF6E0A8), size: 24),
                  ),
                Positioned(
                  left: 14,
                  right: 14,
                  bottom: 14,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.nama,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontFamily: 'serif',
                          fontSize: 15,
                          height: 1.25,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        formatRupiah(item.harga),
                        style: const TextStyle(
                          color: Color(0xFFE9C27A),
                          fontSize: 12.5,
                          letterSpacing: 0.8,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

void _bukaDetail(BuildContext context, MenuItem item) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Tutup',
    barrierColor: Colors.black54,
    transitionDuration: const Duration(milliseconds: 380),
    pageBuilder: (_, _, _) => _Detail(item: item),
    transitionBuilder: (_, anim, _, child) {
      final gerak = CurvedAnimation(parent: anim, curve: Curves.easeOutBack);
      return FadeTransition(
        opacity: anim,
        child: ScaleTransition(
          scale: Tween(begin: 0.7, end: 1.0).animate(gerak),
          child: child,
        ),
      );
    },
  );
}

class _Detail extends StatelessWidget {
  final MenuItem item;

  const _Detail({required this.item});

  @override
  Widget build(BuildContext context) {
    final rasa = _rasa[item.id];

    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Material(
            color: Colors.white,
            clipBehavior: Clip.antiAlias,
            elevation: 16,
            borderRadius: BorderRadius.circular(28),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      SizedBox(height: 230, child: _gambar(item)),
                      Positioned(
                        top: 12,
                        right: 12,
                        child: IconButton.filled(
                          onPressed: () => Navigator.of(context).pop(),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.black45,
                            foregroundColor: Colors.white,
                          ),
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.nama,
                          style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 21,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          formatRupiah(item.harga),
                          style: const TextStyle(
                            color: _maroon,
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          item.deskripsi,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            height: 1.5,
                          ),
                        ),
                        if (rasa != null) ...[
                          const SizedBox(height: 16),
                          const Text(
                            'Rasa',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(rasa.$1),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              for (final r in rasa.$2)
                                Chip(
                                  label: Text(r),
                                  backgroundColor: const Color(0xFFF8ECEC),
                                  side: BorderSide.none,
                                  shape: const StadiumBorder(),
                                ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}