import 'dart:math';
import 'package:flutter/foundation.dart';
import '../models/meja.dart';
import '../models/menu_item.dart';
import '../models/reservasi.dart';
import '../models/user.dart';

class ApiService extends ChangeNotifier {
  ApiService._internal() {
    _seedInitialData();
  }

  static final ApiService instance = ApiService._internal();

  bool _isLoggedIn = false;
  User _user = const User(
    id: 'usr-1',
    nama: 'Nadya Larasati',
    email: 'nadya.larasati@email.com',
    nomorWhatsApp: '0812-8841-9023',
    pengingatWhatsApp: true,
  );

  final List<MenuItem> _menuItems = const [
    MenuItem(
      id: 'm-1',
      nama: 'Iga Bakar Maranggi',
      namaPendek: 'Iga Maranggi',
      deskripsi: 'Iga sapi panggang bumbu ketumbar dengan sambal tomat segar.',
      harga: 128000,
      kategori: KategoriMenu.makanan,
      isFavorit: true,
    ),
    MenuItem(
      id: 'm-2',
      nama: 'Soto Betawi Daging',
      deskripsi:
          'Kuah santan rempah hangat dengan daging sandung lamur dan emping.',
      harga: 78000,
      kategori: KategoriMenu.makanan,
    ),
    MenuItem(
      id: 'm-3',
      nama: 'Nasi Campur Nusantara',
      deskripsi:
          'Rendang daging, sate lilit ayam, urap sayur, dan sambal matah.',
      harga: 92000,
      kategori: KategoriMenu.makanan,
    ),
    MenuItem(
      id: 'd-1',
      nama: 'Es Kopi Gula Aren',
      namaPendek: 'Es Kopi Aren',
      deskripsi:
          'Espresso house blend dengan susu segar dan gula aren organik.',
      harga: 38000,
      kategori: KategoriMenu.minuman,
      isFavorit: true,
    ),
    MenuItem(
      id: 'd-2',
      nama: 'Wedang Rempah Kala',
      deskripsi:
          'Seduhan jahe merah, serai, kayu manis, dan madu hutan hangat.',
      harga: 32000,
      kategori: KategoriMenu.minuman,
    ),
  ];

  final List<Meja> _daftarMeja = const [
    // Taman
    Meja(
      id: 't-01',
      kode: 'T-01',
      kapasitas: 2,
      lokasi: 'Dekat Kolam',
      area: AreaMeja.taman,
    ),
    Meja(
      id: 't-02',
      kode: 'T-02',
      kapasitas: 4,
      lokasi: 'Teras',
      area: AreaMeja.taman,
    ),
    Meja(
      id: 't-03',
      kode: 'T-03',
      kapasitas: 4,
      lokasi: 'Tengah',
      area: AreaMeja.taman,
    ),
    Meja(
      id: 't-04',
      kode: 'T-04',
      kapasitas: 4,
      lokasi: 'Sudut Teduh',
      area: AreaMeja.taman,
    ),
    Meja(
      id: 't-05',
      kode: 'T-05',
      kapasitas: 6,
      lokasi: 'Meja Panjang Keluarga',
      area: AreaMeja.taman,
      isWide: true,
    ),
    // Indoor AC
    Meja(
      id: 'i-01',
      kode: 'I-01',
      kapasitas: 2,
      lokasi: 'Dekat Jendela',
      area: AreaMeja.indoor,
    ),
    Meja(
      id: 'i-02',
      kode: 'I-02',
      kapasitas: 4,
      lokasi: 'Tengah Ruang',
      area: AreaMeja.indoor,
    ),
    Meja(
      id: 'i-03',
      kode: 'I-03',
      kapasitas: 4,
      lokasi: 'Pojok Hangat',
      area: AreaMeja.indoor,
      isTerisi: true,
    ),
    Meja(
      id: 'i-04',
      kode: 'I-04',
      kapasitas: 6,
      lokasi: 'Meja Keluarga',
      area: AreaMeja.indoor,
      isWide: true,
    ),
    // Privat
    Meja(
      id: 'p-01',
      kode: 'P-01',
      kapasitas: 8,
      lokasi: 'Ruang Cendana',
      area: AreaMeja.privat,
      isWide: true,
    ),
    Meja(
      id: 'p-02',
      kode: 'P-02',
      kapasitas: 12,
      lokasi: 'Ruang Mahoni',
      area: AreaMeja.privat,
      isWide: true,
    ),
  ];

  final List<Reservasi> _reservasiList = [];

  void _seedInitialData() {
    _reservasiList.clear();
    _reservasiList.addAll([
      Reservasi(
        id: 'res-1',
        kodeBooking: 'KR-8492',
        tanggal: DateTime(2026, 12, 12),
        jam: '19:00',
        jumlahTamu: 4,
        meja: _daftarMeja.firstWhere((m) => m.kode == 'T-04'),
        namaPemesan: _user.nama,
        pesananMenu: [
          ItemPesanan(menu: _menuItems[0], jumlah: 2),
          ItemPesanan(menu: _menuItems[3], jumlah: 2),
        ],
        status: StatusReservasi.terkonfirmasi,
      ),
      Reservasi(
        id: 'res-2',
        kodeBooking: 'KR-8510',
        tanggal: DateTime(2026, 12, 20),
        jam: '12:30',
        jumlahTamu: 8,
        meja: _daftarMeja.firstWhere((m) => m.kode == 'P-01'),
        namaPemesan: _user.nama,
        status: StatusReservasi.menunggu,
      ),
      Reservasi(
        id: 'res-3',
        kodeBooking: 'KR-8104',
        tanggal: DateTime(2026, 11, 28),
        jam: '19:00',
        jumlahTamu: 2,
        meja: _daftarMeja.firstWhere((m) => m.kode == 'I-01'),
        namaPemesan: _user.nama,
        pesananMenu: [
          ItemPesanan(menu: _menuItems[1], jumlah: 2),
        ],
        status: StatusReservasi.selesai,
      ),
      Reservasi(
        id: 'res-4',
        kodeBooking: 'KR-7945',
        tanggal: DateTime(2026, 11, 15),
        jam: '13:00',
        jumlahTamu: 4,
        meja: _daftarMeja.firstWhere((m) => m.kode == 'T-02'),
        namaPemesan: _user.nama,
        status: StatusReservasi.dibatalkan,
      ),
    ]);
  }

  bool get isLoggedIn => _isLoggedIn;
  User get user => _user;
  List<MenuItem> get menuItems => List.unmodifiable(_menuItems);
  List<Meja> get daftarMeja => List.unmodifiable(_daftarMeja);

  List<MenuItem> menuByKategori(KategoriMenu kategori) =>
      _menuItems.where((m) => m.kategori == kategori).toList();

  List<MenuItem> get menuAndalan =>
      _menuItems.where((m) => m.isFavorit).toList();

  List<Meja> mejaByArea(AreaMeja area) =>
      _daftarMeja.where((m) => m.area == area).toList();

  List<Reservasi> get reservasiAktif =>
      _reservasiList.where((r) => r.status.isAktif).toList();

  List<Reservasi> get riwayatReservasi =>
      _reservasiList.where((r) => !r.status.isAktif).toList();

  static const List<String> jamTersedia = [
    '11:30',
    '13:00',
    '17:30',
    '19:00',
    '20:00',
    '21:00',
  ];

  void login({required String email, required String password}) {
    if (email.trim().isNotEmpty &&
        email.trim().toLowerCase() != _user.email.toLowerCase()) {
      final prefix = email.split('@').first.replaceAll('.', ' ').trim();
      final displayName = prefix.isEmpty
          ? _user.nama
          : prefix
              .split(' ')
              .where((w) => w.isNotEmpty)
              .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
              .join(' ');
      _user = _user.copyWith(nama: displayName, email: email.trim());
    }
    _isLoggedIn = true;
    notifyListeners();
  }

  void register({
    required String nama,
    required String nomorWhatsApp,
    required String email,
    required String password,
  }) {
    _user = User(
      id: 'usr-${DateTime.now().millisecondsSinceEpoch}',
      nama: nama.trim(),
      email: email.trim(),
      nomorWhatsApp: nomorWhatsApp.trim(),
      pengingatWhatsApp: true,
    );
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }

  void updateProfile({
    required String nama,
    required String nomorWhatsApp,
    required String email,
  }) {
    _user = _user.copyWith(
      nama: nama.trim(),
      nomorWhatsApp: nomorWhatsApp.trim(),
      email: email.trim(),
    );
    notifyListeners();
  }

  void togglePengingatWhatsApp(bool value) {
    _user = _user.copyWith(pengingatWhatsApp: value);
    notifyListeners();
  }

  Reservasi buatReservasi({
    required DateTime tanggal,
    required String jam,
    required int jumlahTamu,
    required Meja meja,
    String catatan = '',
    List<ItemPesanan> pesananMenu = const [],
  }) {
    final codeNum = 8520 + Random().nextInt(1400);
    final baru = Reservasi(
      id: 'res-${DateTime.now().millisecondsSinceEpoch}',
      kodeBooking: 'KR-$codeNum',
      tanggal: tanggal,
      jam: jam,
      jumlahTamu: jumlahTamu,
      meja: meja,
      namaPemesan: _user.nama,
      catatan: catatan.trim(),
      pesananMenu: pesananMenu,
      status: StatusReservasi.terkonfirmasi,
    );
    _reservasiList.insert(0, baru);
    notifyListeners();
    return baru;
  }

  void batalkanReservasi(String reservasiId) {
    final idx = _reservasiList.indexWhere((r) => r.id == reservasiId);
    if (idx != -1) {
      _reservasiList[idx] =
          _reservasiList[idx].copyWith(status: StatusReservasi.dibatalkan);
      notifyListeners();
    }
  }
}
