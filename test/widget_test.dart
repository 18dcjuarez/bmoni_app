import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:bmoni_app/features/transfer/presentation/screens/amount_entry_screen.dart';

void main() {
  testWidgets('amount entry shows the input and idle hint', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: AmountEntryScreen())),
    );

    expect(find.text('Amount to send'), findsOneWidget);
    expect(find.text('Enter an amount to see the live quote.'), findsOneWidget);
  });
}
