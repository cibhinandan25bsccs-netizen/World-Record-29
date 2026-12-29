import 'dart:ui' show Size;

import 'package:flutter_test/flutter_test.dart';
import 'package:train_tail/app.dart';

void main() {
  testWidgets('App shell renders Train Tail navigation', (tester) async {
    await tester.pumpWidget(const TrainTailApp());
    expect(find.text('Train Tail'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Treats'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
  });

  testWidgets('Bottom navigation switches between Train Tail tabs', (tester) async {
    await tester.pumpWidget(const TrainTailApp());

    await tester.tap(find.text('Treats'));
    await tester.pumpAndSettle();
    expect(find.text('Training treat calculator'), findsOneWidget);

    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.text('Training history'), findsOneWidget);

    await tester.tap(find.text('Guide'));
    await tester.pumpAndSettle();
    expect(find.text('Training guide'), findsOneWidget);
  });

  testWidgets('Phone layout renders without overflow at 360px width', (tester) async {
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const TrainTailApp());
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Treats'));
    await tester.pumpAndSettle();
    expect(find.text('Training treat calculator'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Guide'));
    await tester.pumpAndSettle();
    expect(find.text('Training guide'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
