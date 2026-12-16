class User {
  final String id;
  final String nama;
  final String email;
  final String nomorWhatsApp;
  final bool pengingatWhatsApp;

  const User({
    required this.id,
    required this.nama,
    required this.email,
    required this.nomorWhatsApp,
    this.pengingatWhatsApp = true,
  });

  String get inisial {
    final parts = nama.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'KR';
    if (parts.length == 1) {
      return parts.first.substring(0, parts.first.length >= 2 ? 2 : 1).toUpperCase();
    }
    return '${parts.first[0]}${parts[1][0]}'.toUpperCase();
  }

  User copyWith({
    String? id,
    String? nama,
    String? email,
    String? nomorWhatsApp,
    bool? pengingatWhatsApp,
  }) {
    return User(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      email: email ?? this.email,
      nomorWhatsApp: nomorWhatsApp ?? this.nomorWhatsApp,
      pengingatWhatsApp: pengingatWhatsApp ?? this.pengingatWhatsApp,
    );
  }
}
