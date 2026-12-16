String formatRupiah(int amount) {
  final isNegative = amount < 0;
  final digits = amount.abs().toString();
  final buffer = StringBuffer();

  for (int i = 0; i < digits.length; i++) {
    final reverseIndex = digits.length - i;
    buffer.write(digits[i]);
    if (reverseIndex > 1 && reverseIndex % 3 == 1) {
      buffer.write('.');
    }
  }

  return '${isNegative ? '-' : ''}Rp $buffer';
}

const List<String> _hariPendek = [
  'Sen',
  'Sel',
  'Rab',
  'Kam',
  'Jum',
  'Sab',
  'Min',
];

const List<String> _bulanPendek = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'Mei',
  'Jun',
  'Jul',
  'Agu',
  'Sep',
  'Okt',
  'Nov',
  'Des',
];

const List<String> _bulanPanjang = [
  'Januari',
  'Februari',
  'Maret',
  'April',
  'Mei',
  'Juni',
  'Juli',
  'Agustus',
  'September',
  'Oktober',
  'November',
  'Desember',
];

String formatHariPendek(DateTime date) => _hariPendek[date.weekday - 1];

String formatTanggalPendek(DateTime date) {
  final hari = _hariPendek[date.weekday - 1];
  final bulan = _bulanPendek[date.month - 1];
  return '$hari, ${date.day} $bulan';
}

String formatTanggalLengkap(DateTime date) {
  final hari = _hariPendek[date.weekday - 1];
  final bulan = _bulanPendek[date.month - 1];
  return '$hari, ${date.day} $bulan ${date.year}';
}

String formatBulanTahun(DateTime date) {
  return '${_bulanPanjang[date.month - 1]} ${date.year}';
}
