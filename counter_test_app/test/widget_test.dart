import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:counter_test_app/main.dart';

void main() {
  testWidgets('Counter increments and decrements correctly', (tester) async {
    await tester.pumpWidget(const CounterApp());

    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.byKey(const Key('incrementButton')));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.byKey(const Key('decrementButton')));
    await tester.pump();

    expect(find.text('0'), findsOneWidget);
  });
}