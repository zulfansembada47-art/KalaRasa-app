import 'meja.dart';
import 'menu_item.dart';

enum StatusReservasi {
  terkonfirmasi('Terkonfirmasi'),
  menunggu('Menunggu'),
  selesai('Selesai'),
  dibatalkan('Dibatalkan');

  final String label;
  const StatusReservasi(this.label);

  bool get isAktif =>
      this == StatusReservasi.terkonfirmasi || this == StatusReservasi.menunggu;
}

class ItemPesanan {
  final MenuItem menu;
  final int jumlah;

  const ItemPesanan({
    required this.menu,
    required this.jumlah,
  });

  int get subtotal => menu.harga * jumlah;
}

class Reservasi {
  final String id;
  final String kodeBooking;
  final DateTime tanggal;
  final String jam;
  final int jumlahTamu;
  final Meja meja;
  final String namaPemesan;
  final String catatan;
  final List<ItemPesanan> pesananMenu;
  final StatusReservasi status;
  final int dibayar;

  const Reservasi({
    required this.id,
    required this.kodeBooking,
    required this.tanggal,
    required this.jam,
    required this.jumlahTamu,
    required this.meja,
    required this.namaPemesan,
    this.catatan = '',
    this.pesananMenu = const [],
    required this.status,
    this.dibayar = 0,
  });

  int get totalHargaMenu =>
      pesananMenu.fold(0, (sum, item) => sum + item.subtotal);

  int get totalBayar =>
      totalHargaMenu + meja.area.biaya;

  int get totalItemMenu =>
      pesananMenu.fold(0, (sum, item) => sum + item.jumlah);
  

  Reservasi copyWith({
    StatusReservasi? status,
  }) {
    return Reservasi(
      id: id,
      kodeBooking: kodeBooking,
      tanggal: tanggal,
      jam: jam,
      jumlahTamu: jumlahTamu,
      meja: meja,
      namaPemesan: namaPemesan,
      catatan: catatan,
      pesananMenu: pesananMenu,
      status: status ?? this.status,
      dibayar: dibayar,
    );
  }
}
