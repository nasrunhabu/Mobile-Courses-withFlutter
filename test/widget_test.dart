import 'package:flutter_app/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('login opens home without requiring credentials', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    expect(find.text('Destinasi Populer'), findsOneWidget);
  });

  testWidgets('a destination can be saved and removed', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byType(FilledButton));
    await tester.pumpAndSettle();

    final saveButton = find.byTooltip('Simpan destinasi').first;
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pump();

    await tester.tap(find.text('Tersimpan'));
    await tester.pumpAndSettle();
    expect(find.text('Pulau Komodo'), findsOneWidget);

    await tester.tap(find.byTooltip('Hapus dari tersimpan').last);
    await tester.pumpAndSettle();
    expect(find.text('Belum ada destinasi tersimpan'), findsOneWidget);
  });
}
