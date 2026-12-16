enum AreaMeja {
  taman('Taman', 'Taman Terbuka', 'AREA TAMAN TERBUKA', '2-8 tamu'),
  indoor('Indoor AC', 'Indoor AC', 'AREA INDOOR AC', '2-6 tamu'),
  privat('Privat', 'Ruang Privat', 'AREA RUANG PRIVAT', '6-12 tamu');

  final String tabLabel;
  final String namaLengkap;
  final String headerLabel;
  final String kapasitasLabel;

  const AreaMeja(
    this.tabLabel,
    this.namaLengkap,
    this.headerLabel,
    this.kapasitasLabel,
  );
}

class Meja {
  final String id;
  final String kode;
  final int kapasitas;
  final String lokasi;
  final AreaMeja area;
  final bool isTerisi;
  final bool isWide;

  const Meja({
    required this.id,
    required this.kode,
    required this.kapasitas,
    required this.lokasi,
    required this.area,
    this.isTerisi = false,
    this.isWide = false,
  });

  String get deskripsiSingkat => '$kapasitas Kursi • $lokasi';
}
