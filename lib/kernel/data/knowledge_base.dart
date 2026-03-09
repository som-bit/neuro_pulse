import 'package:flutter/foundation.dart'; // Required for debugPrint
import 'package:drift/drift.dart';
import 'package:neuropulse/kernel/agent/tools/embedding_service.dart';
import 'db/neuro_database.dart';

/// The KnowledgeBase manages the local "Memory" of the AI.
/// It takes human text, converts it into machine-readable math (vectors),
/// and stores it. Later, it can search those vectors to find relevant medical data.
class KnowledgeBase {
  final NeuroDatabase _db;
  final EmbeddingService _embedder;

  KnowledgeBase(this._db, this._embedder);

  /// INGESTION: The process of reading a document and memorizing it.
  Future<void> ingest(String documentId, String content) async {
    debugPrint('📥 [Ingest] Starting ingestion for document: $documentId');

    // 1. CHUNKING
    // LLMs and vector databases work best with small, focused paragraphs.
    // We split the massive document into smaller chunks based on double newlines.
    final chunks = content
        .split('\n\n')
        .where((c) => c.trim().isNotEmpty)
        .toList();
    debugPrint('✂️ [Ingest] Document split into ${chunks.length} chunks.');

    for (var i = 0; i < chunks.length; i++) {
      final chunkText = chunks[i];

      // 2. EMBEDDING (Text -> Numbers)
      // We pass the English text to the AI model, which returns a List<double>.
      // This list of 768 numbers represents the "meaning" of the text.
      final vector = await _embedder.embed(chunkText);

      // 3. STORE THE TEXT (Standard Relational Database)
      // We save the readable English text into standard SQLite using Drift.
      // Drift automatically generates and returns a unique integer ID for this row.
      final id = await _db
          .into(_db.medicalGuidelines)
          .insert(
            MedicalGuidelinesCompanion.insert(
              content: chunkText,
              source: documentId,
              createdAt: Value(DateTime.now()),
            ),
          );

      // 4. STORE THE VECTOR (Virtual Vector Database)
      // We use raw SQL to insert the vector into the `sqlite-vec` virtual table.
      // CRITICAL LINK: We use the exact same `id` from step 3 as the `rowid` here.
      // This binds the math (vector) to the English text.
      await _db.customStatement(
        'INSERT INTO vector_store(rowid, embedding) VALUES (?, ?)',
        [
          id,
          vector.toString(),
        ], // sqlite-vec parses the String "[0.1, 0.2]" into a binary blob
      );

      debugPrint(
        '   ✅ [Ingest] Embedded and linked chunk $i (${chunkText.length} characters)',
      );
    }
    debugPrint(
      '🎉 [Ingest] Complete: ${chunks.length} total vectors stored safely on device.',
    );
  }

  /// SEMANTIC SEARCH: Finding information by "meaning" rather than exact keywords.
  Future<List<String>> semanticSearch(String query, {int limit = 3}) async {
    debugPrint('🔍 [Search] Running semantic search for: "$query"');

    // 1. EMBED THE QUERY
    // Turn the user's question (e.g., "Assess for malaria") into a vector
    // so we can compare it mathematically against our stored chunks.
    final queryVector = await _embedder.embed(query);
    final vectorString = queryVector.toString();

    // 2. THE VECTOR QUERY (Cosine Distance)
    // We use a subquery to isolate the heavy vector math.
    // `MATCH` tells sqlite-vec to find the nearest vectors.
    final results = await _db
        .customSelect(
          '''
      SELECT 
        g.content, 
        search.distance
      FROM (
        SELECT rowid, distance
        FROM vector_store
        WHERE embedding MATCH ?1
        ORDER BY distance
        LIMIT ?2
      ) AS search
      -- 3. THE JOIN
      -- We take the `rowid` of the winning vectors and link them back to 
      -- the standard table to grab the actual readable English text.
      INNER JOIN medical_guidelines g ON g.id = search.rowid
      ORDER BY search.distance ASC
      ''',
          variables: [
            Variable(
              vectorString,
            ), // ?1: The math representation of the user's question
            Variable(limit), // ?2: How many results to return (default 3)
          ],
          // Drift needs to know which real tables this raw SQL touches so it can
          // trigger stream updates if the UI is actively listening.
          readsFrom: {_db.medicalGuidelines},
        )
        .get();

    debugPrint('🎯 [Search] Found ${results.length} highly relevant matches.');

    // Extract just the English text from the SQL result rows and return it.
    return results.map((row) => row.read<String>('content')).toList();
  }
}
