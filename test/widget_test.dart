import 'package:flutter_test/flutter_test.dart';
import 'package:aplikasi_mobile/main.dart';
import 'package:aplikasi_mobile/services/api_service.dart';

void main() {
  setUp(() {
    if (ApiService.instance.isLoggedIn) {
      ApiService.instance.logout();
    }
  });

  testWidgets('Auth to Home and 3-step reservation flow', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KalaRasaApp());

    // Auth screen
    expect(find.text('Kala Rasa'), findsOneWidget);
    expect(find.text('Masuk ke Akun'), findsOneWidget);

    await tester.tap(find.text('Masuk ke Akun'));
    await tester.pumpAndSettle();

    // Home screen
    expect(find.text('Kala Rasa Senopati'), findsOneWidget);
    expect(find.text('Buat Reservasi Meja'), findsOneWidget);

    // Navigate to Menu tab and back to Beranda
    await tester.tap(find.text('Menu'));
    await tester.pumpAndSettle();
    expect(find.text('Daftar Menu'), findsOneWidget);
    expect(find.text('Iga Bakar Maranggi'), findsOneWidget);

    // Navigate to Reservasi tab
    await tester.tap(find.text('Reservasi'));
    await tester.pumpAndSettle();
    expect(find.text('Reservasi Saya'), findsOneWidget);
    expect(find.text('KR-8492'), findsOneWidget);

    // Navigate to Profil tab
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    expect(find.text('Nadya Larasati'), findsNWidgets(2));
    expect(find.text('Pelanggan Terdaftar'), findsOneWidget);

    // Go back to Beranda and start reservation flow
    await tester.tap(find.text('Beranda'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Buat Reservasi Meja'));
    await tester.pumpAndSettle();

    expect(find.text('Buat Reservasi'), findsOneWidget);
    expect(find.text('Langkah 1 dari 3'), findsOneWidget);

    // Step 1 -> Step 2
    await tester.tap(find.text('Lanjut Pilih Meja'));
    await tester.pumpAndSettle();

    expect(find.text('Pilih Meja'), findsOneWidget);
    expect(find.text('Langkah 2 dari 3'), findsOneWidget);

    // Step 2 -> Step 3
    await tester.tap(find.text('Lanjut Pilih Menu'));
    await tester.pumpAndSettle();

    expect(find.text('Pilih Menu'), findsOneWidget);
    expect(find.text('Langkah 3 dari 3'), findsOneWidget);
    expect(find.text('Rp 332.000'), findsOneWidget);

    // Confirm reservation -> Success ticket
    await tester.tap(find.text('Konfirmasi Reservasi'));
    await tester.pumpAndSettle();

    expect(find.text('Reservasi Berhasil'), findsOneWidget);
    expect(find.text('Lihat Status & Riwayat'), findsOneWidget);
  });
}
