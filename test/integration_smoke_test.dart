import 'dart:io';

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:neuropulse/kernel/agent/orchestration/agent_events.dart';
import 'package:neuropulse/kernel/agent/orchestration/neuro_agent.dart';
import 'package:neuropulse/kernel/agent/tools/embedding_service.dart';
import 'package:neuropulse/kernel/data/db/neuro_database.dart';
import 'package:neuropulse/kernel/data/knowledge_base.dart';
import 'package:neuropulse/ui/gen_ui/widget_catalog.dart';
import 'package:sqlite3/open.dart';
import 'dart:ffi';

void main() {
  testWidgets('🚀 System Integration: RAG -> Agent -> GenUI', (WidgetTester tester) async {
    // --- 1. SETUP (The "Iron Foundation") ---
    if (Platform.isMacOS) {
       final paths = [
        '/opt/homebrew/opt/sqlite/lib/libsqlite3.dylib',
        '/usr/local/opt/sqlite/lib/libsqlite3.dylib', 
        '/opt/homebrew/lib/libsqlite3.dylib',
      ];
      for (final path in paths) {
        if (File(path).existsSync()) {
          open.overrideFor(OperatingSystem.macOS, () => DynamicLibrary.open(path));
          break;
        }
      }
    }

    final db = NeuroDatabase.forTesting(
      NativeDatabase.memory(setup: (db) => NeuroDatabase.setupVectorExtension(db))
    );
    final embedder = EmbeddingService(Dio());
    final kb = KnowledgeBase(db, embedder);
    final agent = NeuroAgent(kb);

    // --- 2. INGESTION (Teaching the Brain) ---
    await kb.ingest('protocol_1', 'Malaria Protocol: Check Vitals and Dosage.');

    // --- 3. EXECUTION (The "User" asks) ---
    print('\n🤖 User: "Assess patient for malaria"');
    
    // We collect all events emitted by the agent
    final events = await agent.process('Assess patient for malaria').toList();

    // --- 4. VERIFICATION (Did the Agent think correctly?) ---
    
    // Check 1: Did it find the info?
    final hasProtocolInfo = events.any((e) => e is AgentMessage && e.text.contains("Malaria Protocol"));
    expect(hasProtocolInfo, isTrue, reason: "Agent should find the RAG context");

    // Check 2: Did it decide to show a UI?
    final uiEvent = events.firstWhere((e) => e is AgentUiRequest) as AgentUiRequest;
    print('✨ Agent decided to show UI: ${uiEvent.schema['type']}');
    
    expect(uiEvent.schema['child']['type'], equals('column'));

    // --- 5. RENDERING (Did the Body react?) ---
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: WidgetCatalog.buildFromSchema(uiEvent.schema),
        ),
      ),
    );

    // Check 3: Is the "Malaria Assessment" header visible?
    expect(find.text('Malaria Assessment'), findsOneWidget);
    
    // Check 4: Are the input fields visible?
    expect(find.text('BP'), findsOneWidget);
    
    print('✅ SUCCESS: Full loop complete. Database -> Agent -> Pixel.');
    
    await db.close();
  });
}