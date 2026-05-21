import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rhythmquest/app.dart';

void main() {
  testWidgets('RhythmQuest app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: RhythmQuestApp(),
      ),
    );

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
