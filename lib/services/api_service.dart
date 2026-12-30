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
      
    MenuItem(id: 'm-1', nama: 'Iga Bakar Maranggi', namaPendek: 'Iga Maranggi', harga: 128000, kategori: KategoriMenu.makanan, isFavorit: true,
        deskripsi: 'Iga sapi panggang bumbu ketumbar dengan sambal tomat segar.'),
    MenuItem(id: 'm-2', nama: 'Soto Betawi Daging', harga: 78000, kategori: KategoriMenu.makanan,
        deskripsi: 'Kuah santan rempah hangat dengan daging sandung lamur dan emping.'),
    MenuItem(id: 'm-3', nama: 'Nasi Campur Nusantara', harga: 92000, kategori: KategoriMenu.makanan,
        deskripsi: 'Rendang daging, sate lilit ayam, urap sayur, dan sambal matah.'),
    MenuItem(id: 'd-1', nama: 'Es Kopi Gula Aren', namaPendek: 'Es Kopi Aren', harga: 38000, kategori: KategoriMenu.minuman, isFavorit: true,
        deskripsi: 'Espresso house blend dengan susu segar dan gula aren organik.'),
    MenuItem(id: 'd-2', nama: 'Wedang Rempah Kala', harga: 32000, kategori: KategoriMenu.minuman,
        deskripsi: 'Seduhan jahe merah, serai, kayu manis, dan madu hutan hangat.'),

    // Makanan
    MenuItem(id: 'm-4', nama: 'Rawon Buntut', harga: 115000, kategori: KategoriMenu.makanan,
        deskripsi: 'Buntut sapi empuk berkuah kluwek hitam dengan tauge dan sambal terasi.'),
    MenuItem(id: 'm-5', nama: 'Rendang Sapi Minang', harga: 98000, kategori: KategoriMenu.makanan,
        deskripsi: 'Daging sapi dimasak lama dengan santan dan rempah hingga kering meresap.'),
    MenuItem(id: 'm-6', nama: 'Ayam Betutu Bali', harga: 89000, kategori: KategoriMenu.makanan,
        deskripsi: 'Ayam berbumbu base genep yang dimasak perlahan, pedas dan wangi.'),
    MenuItem(id: 'm-7', nama: 'Bebek Goreng Sambal Matah', harga: 95000, kategori: KategoriMenu.makanan,
        deskripsi: 'Bebek renyah di luar, empuk di dalam, dengan irisan sambal matah.'),
    MenuItem(id: 'm-8', nama: 'Sate Lilit Bali', harga: 72000, kategori: KategoriMenu.makanan,
        deskripsi: 'Cincangan ikan berbumbu kelapa yang dililit pada batang serai.'),
    MenuItem(id: 'm-9', nama: 'Sate Ayam Madura', harga: 65000, kategori: KategoriMenu.makanan,
        deskripsi: 'Sate ayam bakar arang dengan saus kacang kental dan lontong.'),
    MenuItem(id: 'm-10', nama: 'Gudeg Yogya', harga: 68000, kategori: KategoriMenu.makanan,
        deskripsi: 'Nangka muda manis gurih dengan ayam, telur, dan sambal krecek.'),
    MenuItem(id: 'm-11', nama: 'Nasi Liwet Solo', harga: 62000, kategori: KategoriMenu.makanan,
        deskripsi: 'Nasi gurih santan dengan ayam suwir, labu siam, dan areh.'),
    MenuItem(id: 'm-12', nama: 'Nasi Uduk Betawi', harga: 58000, kategori: KategoriMenu.makanan,
        deskripsi: 'Nasi santan wangi dengan ayam goreng, tempe orek, dan sambal kacang.'),
    MenuItem(id: 'm-13', nama: 'Ayam Taliwang', harga: 88000, kategori: KategoriMenu.makanan,
        deskripsi: 'Ayam bakar khas Lombok berlumur sambal cabai dan terasi.'),
    MenuItem(id: 'm-14', nama: 'Coto Makassar', harga: 75000, kategori: KategoriMenu.makanan,
        deskripsi: 'Sup daging berkuah kacang dan rempah, disajikan dengan ketupat.'),
    MenuItem(id: 'm-15', nama: 'Pempek Palembang', harga: 55000, kategori: KategoriMenu.makanan,
        deskripsi: 'Olahan ikan kenyal dengan kuah cuko asam manis pedas.'),
    MenuItem(id: 'm-16', nama: 'Gado-Gado Jakarta', harga: 52000, kategori: KategoriMenu.makanan,
        deskripsi: 'Sayuran rebus, tahu, tempe, dan telur dengan saus kacang.'),
    MenuItem(id: 'm-17', nama: 'Ikan Bakar Jimbaran', harga: 118000, kategori: KategoriMenu.makanan,
        deskripsi: 'Ikan segar bakar berbumbu Bali dengan plecing kangkung.'),
    MenuItem(id: 'm-18', nama: 'Papeda Ikan Kuah Kuning', harga: 85000, kategori: KategoriMenu.makanan,
        deskripsi: 'Bubur sagu khas Papua dan Maluku dengan ikan berkuah kunyit.'),
    MenuItem(id: 'm-19', nama: 'Mie Aceh', harga: 64000, kategori: KategoriMenu.makanan,
        deskripsi: 'Mie tebal berbumbu kari pedas dengan daging sapi dan emping.'),
    MenuItem(id: 'm-20', nama: 'Konro Bakar Makassar', harga: 135000, kategori: KategoriMenu.makanan,
        deskripsi: 'Iga sapi bakar berbumbu kluwek dengan saus kacang dan kuah hangat.'),

    // Minuman
    MenuItem(id: 'd-3', nama: 'Es Cendol', harga: 30000, kategori: KategoriMenu.minuman,
        deskripsi: 'Cendol pandan dengan santan, gula merah cair, dan es serut.'),
    MenuItem(id: 'd-4', nama: 'Es Dawet Ayu', harga: 30000, kategori: KategoriMenu.minuman,
        deskripsi: 'Dawet khas Banjarnegara dengan santan segar dan gula aren.'),
    MenuItem(id: 'd-5', nama: 'Es Teler', harga: 35000, kategori: KategoriMenu.minuman,
        deskripsi: 'Alpukat, kelapa muda, dan nangka dengan susu manis.'),
    MenuItem(id: 'd-6', nama: 'Es Doger', harga: 32000, kategori: KategoriMenu.minuman,
        deskripsi: 'Es santan merah muda dengan tape, ketan hitam, dan alpukat.'),
    MenuItem(id: 'd-7', nama: 'Es Campur', harga: 34000, kategori: KategoriMenu.minuman,
        deskripsi: 'Aneka buah, cincau, dan kolang-kaling dengan sirup dan susu.'),
    MenuItem(id: 'd-8', nama: 'Es Kelapa Muda', harga: 30000, kategori: KategoriMenu.minuman,
        deskripsi: 'Air dan daging kelapa muda segar dengan sedikit gula aren.'),
    MenuItem(id: 'd-9', nama: 'Bajigur', harga: 28000, kategori: KategoriMenu.minuman,
        deskripsi: 'Minuman hangat Sunda dari santan, gula aren, dan jahe.'),
    MenuItem(id: 'd-10', nama: 'Bandrek', harga: 28000, kategori: KategoriMenu.minuman,
        deskripsi: 'Seduhan jahe dan gula merah dengan rempah yang menghangatkan.'),
    MenuItem(id: 'd-11', nama: 'Wedang Uwuh', harga: 30000, kategori: KategoriMenu.minuman,
        deskripsi: 'Racikan khas Imogiri dari secang, jahe, cengkih, dan daun pala.'),
    MenuItem(id: 'd-12', nama: 'Wedang Ronde', harga: 32000, kategori: KategoriMenu.minuman,
        deskripsi: 'Bola ketan isi kacang dalam kuah jahe hangat.'),
    MenuItem(id: 'd-13', nama: 'Bir Pletok', harga: 28000, kategori: KategoriMenu.minuman,
        deskripsi: 'Minuman rempah Betawi tanpa alkohol, merah dari kayu secang.'),
    MenuItem(id: 'd-14', nama: 'Beras Kencur', harga: 26000, kategori: KategoriMenu.minuman,
        deskripsi: 'Jamu segar dari beras, kencur, jahe, dan gula aren.'),
    MenuItem(id: 'd-15', nama: 'Teh Talua', harga: 30000, kategori: KategoriMenu.minuman,
        deskripsi: 'Teh khas Minang dengan kocokan kuning telur, gula, dan jeruk nipis.'),
  ];
  

  final List<Meja> _daftarMeja = const [
    // Taman
        // Tambahan Taman
    Meja(id: 't-06', kode: 'T-06', kapasitas: 2, lokasi: 'Dekat Lampu Taman', area: AreaMeja.taman),
    Meja(id: 't-07', kode: 'T-07', kapasitas: 2, lokasi: 'Sisi Kolam', area: AreaMeja.taman),
    Meja(id: 't-08', kode: 'T-08', kapasitas: 4, lokasi: 'Bawah Pohon', area: AreaMeja.taman),
    Meja(id: 't-09', kode: 'T-09', kapasitas: 6, lokasi: 'Gazebo', area: AreaMeja.taman),
    Meja(id: 't-10', kode: 'T-10', kapasitas: 8, lokasi: 'Meja Panjang Taman', area: AreaMeja.taman, isWide: true),
    // Tambahan Indoor
    Meja(id: 'i-05', kode: 'I-05', kapasitas: 2, lokasi: 'Sisi Jendela', area: AreaMeja.indoor),
    Meja(id: 'i-06', kode: 'I-06', kapasitas: 2, lokasi: 'Dekat Bar', area: AreaMeja.indoor),
    Meja(id: 'i-07', kode: 'I-07', kapasitas: 4, lokasi: 'Sofa', area: AreaMeja.indoor),
    Meja(id: 'i-08', kode: 'I-08', kapasitas: 4, lokasi: 'Sudut Tenang', area: AreaMeja.indoor),
    Meja(id: 'i-09', kode: 'I-09', kapasitas: 6, lokasi: 'Meja Bundar', area: AreaMeja.indoor),
    Meja(id: 'i-10', kode: 'I-10', kapasitas: 6, lokasi: 'Meja Keluarga Besar', area: AreaMeja.indoor, isWide: true),
    // Tambahan Privat
    Meja(id: 'p-03', kode: 'P-03', kapasitas: 6, lokasi: 'Ruang Jati', area: AreaMeja.privat),
    Meja(id: 'p-04', kode: 'P-04', kapasitas: 8, lokasi: 'Ruang Meranti', area: AreaMeja.privat),
    Meja(id: 'p-05', kode: 'P-05', kapasitas: 12, lokasi: 'Ruang Ulin', area: AreaMeja.privat, isWide: true),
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
    int dibayar = 0,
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
      dibayar: dibayar,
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

  void ubahStatusReservasi(String reservasiId, StatusReservasi status) {
    final idx = _reservasiList.indexWhere((r) => r.id == reservasiId);
    if (idx != -1) {
      _reservasiList[idx] = _reservasiList[idx].copyWith(status: status);
      notifyListeners();
    }
  }

  int hapusReservasi(String reservasiId) {
    final idx = _reservasiList.indexWhere((r) => r.id == reservasiId);
    if (idx != -1) {
      _reservasiList.removeAt(idx);
      notifyListeners();
    }
    return idx;
  }

  void sisipkanReservasi(int index, Reservasi reservasi) {
    final safeIndex = index.clamp(0, _reservasiList.length);
    _reservasiList.insert(safeIndex, reservasi);
    notifyListeners();
  }

  Future<void> muatUlangData({
    Duration delay = const Duration(milliseconds: 700),
  }) async {
    await Future.delayed(delay);
    notifyListeners();
  }
}
