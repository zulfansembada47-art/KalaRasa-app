enum KategoriMenu {
  makanan('Makanan'),
  minuman('Minuman');

  final String label;
  const KategoriMenu(this.label);
}

class MenuItem {
  final String id;
  final String nama;
  final String namaPendek;
  final String deskripsi;
  final int harga;
  final KategoriMenu kategori;
  final bool isFavorit;

  const MenuItem({
    required this.id,
    required this.nama,
    String? namaPendek,
    required this.deskripsi,
    required this.harga,
    required this.kategori,
    this.isFavorit = false,
  }) : namaPendek = namaPendek ?? nama;
}
