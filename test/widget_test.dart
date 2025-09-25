import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:food_app/main.dart';

void main() {
  testWidgets('App memuat HomeScreen dengan logo Kuliner Nusantara',
          (WidgetTester tester) async {
        // Build app
        await tester.pumpWidget(const MyApp());

        // Cek apakah AppBar ada
        expect(find.byType(AppBar), findsOneWidget);

        // Cek apakah ada Image (logo/asset)
        expect(find.byType(Image), findsWidgets);

        // Cek apakah teks kategori muncul
        expect(find.text('Daging'), findsOneWidget);
        expect(find.text('Ikan'), findsOneWidget);
        expect(find.text('Sayur'), findsOneWidget);
      });
}