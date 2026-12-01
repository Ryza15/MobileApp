import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_nusantara/main.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets(
      'Jelajah Nusantara displays destinations, filters, and bottom sheet',
      (WidgetTester tester) async {
    await tester.pumpWidget(const JelajahNusantaraApp());

    expect(find.text('Jelajah Nusantara'), findsOneWidget);
    expect(find.text('Destinasi Populer'), findsOneWidget);
    expect(find.text('Jelajahi Indonesia'), findsOneWidget);
    expect(find.text('8 Lokasi'), findsOneWidget);

    // Filter kategori Pantai & Laut
    await tester.tap(find.text('Pantai & Laut'));
    await tester.pumpAndSettle();
    expect(find.text('3 Lokasi'), findsOneWidget);

    // Kembali ke Semua lalu cari Bromo
    await tester.tap(find.text('Semua'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Bromo');
    await tester.pumpAndSettle();

    expect(find.text('1 Lokasi'), findsOneWidget);
    expect(find.text('Taman Nasional Bromo'), findsOneWidget);

    // Buka detail bottom sheet tanpa navigasi halaman
    await tester.tap(find.text('Taman Nasional Bromo'));
    await tester.pumpAndSettle();
    expect(find.text('Daya Tarik Utama'), findsOneWidget);
  });
}
