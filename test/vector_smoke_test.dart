import 'dart:ffi';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:drift/native.dart'; // Import for NativeDatabase
import 'package:flutter_test/flutter_test.dart';
import 'package:neuropulse/kernel/agent/tools/embedding_service.dart';
import 'package:neuropulse/kernel/data/db/neuro_database.dart';
import 'package:neuropulse/kernel/data/knowledge_base.dart';
import 'package:sqlite3/open.dart';
import 'package:sqlite3/sqlite3.dart';

void main() {
  test('🧠 Brain Test: Ingest and Retrieve with Dio Service', () async {
    // 1. Setup DB Logic (FFI Override)
    // We still need to point to the correct Homebrew SQLite binary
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
    
    // 2. Initialize Dependencies with IN-MEMORY Database
    final dio = Dio(); 
    final embedder = EmbeddingService(dio);

    // FIX: Use the .forTesting constructor with an In-Memory executor
    final db = NeuroDatabase.forTesting(
      NativeDatabase.memory(
        setup: (database) {
          // Explicitly load the vector extension into the memory DB
          NeuroDatabase.setupVectorExtension(database);
        },
      ),
    );

    final kb = KnowledgeBase(db, embedder);

    // 3. Ingest "Medical Knowledge"
    const malariaProtocol = '''
    Malaria Treatment Protocol:
    For uncomplicated malaria, the first-line treatment is Artemisinin-based combination therapy (ACT).
    Dosage: Artemether 20mg + Lumefantrine 120mg.
    ''';

    // 4. Ingest
    await kb.ingest('WHO_Malaria_2025', malariaProtocol);

    // 5. Query
    print('\n🔎 Querying: "What is the dosage for malaria?"');
    final results = await kb.semanticSearch('What is the dosage for malaria?');

    // 6. Verify
    print('📝 Results found: ${results.length}');
    for (var r in results) {
      print('   > $r');
    }

    expect(results.length, greaterThan(0));
    expect(results.first, contains('Artemether'));
    
    await db.close();
  });
}