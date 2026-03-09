import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:neuropulse/ui/gen_ui/widget_catalog.dart';

void main() {
  testWidgets('🎨 GenUI Smoke Test: Renders JSON to Widgets', (WidgetTester tester) async {
    // 1. The "AI" Output (A JSON structure)
    final aiPayload = {
      "type": "column",
      "children": [
        {
          "type": "text",
          "content": "Patient Assessment",
          "size": 24,
          "bold": true
        },
        {
          "type": "card",
          "child": {
             "type": "vitals_input",
             "fields": ["bp", "hr", "temp"]
          }
        },
        {
           "type": "unknown_widget_test", // Testing fallback
           "foo": "bar"
        }
      ]
    };

    // 2. Build the UI
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: WidgetCatalog.buildFromSchema(aiPayload),
        ),
      ),
    );

    // 3. Verify
    // Should see the header
    expect(find.text('Patient Assessment'), findsOneWidget);
    
    // Should see the Vitals Input labels (BP, HR, TEMP)
    expect(find.text('BP'), findsOneWidget);
    expect(find.text('TEMP'), findsOneWidget);

    // Should see the Error Fallback for the unknown widget
    expect(find.text('⚠️ Unknown Widget: unknown_widget_test'), findsOneWidget);

    print('✅ GenUI is correctly parsing JSON into Flutter Widgets.');
  });
}