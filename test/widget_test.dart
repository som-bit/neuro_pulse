import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:neuropulse/ui/gen_ui/widget_catalog.dart';

void main() {
  testWidgets('GenUI and Riverpod Wiring Test', (WidgetTester tester) async {
    // 1. Define a mock AI-generated UI payload
    final mockUi = {
      "type": "card",
      "child": {
        "type": "text",
        "content": "NeuroPulse Active",
        "bold": true,
        "size": 20
      }
    };

    // 2. Build our app within a ProviderScope (The Riverpod Nervous System)
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: WidgetCatalog.buildFromSchema(mockUi),
          ),
        ),
      ),
    );

    // 3. Verify the GenUI correctly rendered the "AI" request
    expect(find.text('NeuroPulse Active'), findsOneWidget);
    
    // Verify it is wrapped in a Card
    expect(find.byType(Card), findsOneWidget);
  });
}