import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tugas_week_1_2/data/catalog_data.dart';
import 'package:tugas_week_1_2/main.dart';

void main() {
  testWidgets('CatalogPage renders all sections from Dart data models', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();

    // Header
    expect(find.text(storeProfile.storeName), findsOneWidget);
    expect(find.text(storeProfile.tagline), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);

    // Stats (arithmetic from favoriteCatalogItems)
    expect(find.text('${countTotalItems(favoriteCatalogItems)}'), findsOneWidget);
    expect(
      find.text(formatRating(calculateAverageRating(favoriteCatalogItems))),
      findsOneWidget,
    );
    expect(
      find.text(formatRupiah(calculateAveragePrice(favoriteCatalogItems))),
      findsOneWidget,
    );

    // Items & null-safety fallback
    for (final item in favoriteCatalogItems) {
      expect(find.text(item.title), findsOneWidget);
    }
    expect(find.text(catalogCopy.fallbackTastingNote), findsOneWidget);

    // Branching labels
    expect(find.text('Favorit Kurator'), findsWidgets);
    expect(find.text('Populer'), findsOneWidget);
    expect(find.text('Pilihan Harian'), findsOneWidget);
    expect(find.text('Sisa 4'), findsOneWidget);

    // Primary button
    expect(find.text(catalogCopy.primaryActionLabel), findsOneWidget);
  });
}
