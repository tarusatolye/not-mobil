import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:saber/tarus/acilis_ekrani.dart';
import 'package:saber/tarus/acilis_yollari.dart';

void main() {
  const ekran = Key('tarus-acilis');
  const uygulama = AcilisKatmani(
    child: Text('uygulama', textDirection: TextDirection.ltr),
  );

  testWidgets('uygulama altta kurulur, açılış bir kez oynayıp kalkar', (
    tester,
  ) async {
    await tester.pumpWidget(uygulama);
    expect(find.byKey(ekran), findsOneWidget);
    expect(find.text('uygulama'), findsOneWidget);
    expect(find.textContaining('Yükleniyor'), findsNothing);

    await tester.pumpAndSettle();
    expect(find.byKey(ekran), findsNothing);
    expect(find.text('uygulama'), findsOneWidget);
  });

  for (final (parlaklik, renk) in [
    (Brightness.light, acilisAcik),
    (Brightness.dark, acilisKoyu),
  ]) {
    testWidgets('zemin sistem görünümünü izler: ${parlaklik.name}', (
      tester,
    ) async {
      tester.platformDispatcher.platformBrightnessTestValue = parlaklik;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

      await tester.pumpWidget(uygulama);
      final zemin = tester.widget<ColoredBox>(
        find.descendant(
          of: find.byKey(ekran),
          matching: find.byType(ColoredBox),
        ),
      );
      expect(zemin.color, renk.zemin);
      await tester.pumpAndSettle();
    });
  }

  test('ad yolları işaretin altında, tuvalin içinde', () {
    final ad = acilisTarusYolu().getBounds().expandToInclude(
      acilisUrunYolu().getBounds(),
    );
    expect(ad.top, greaterThan(acilisIsaretKaymasi + 96));
    expect(ad.center.dx, closeTo(acilisTuvali / 2, 2));
    expect(ad.bottom, lessThan(acilisTuvali));
  });
}
