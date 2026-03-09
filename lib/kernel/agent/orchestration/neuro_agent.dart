import 'dart:async';
import 'package:flutter/foundation.dart'; // Required for debugPrint
import '../../data/knowledge_base.dart';
import 'agent_events.dart';

class NeuroAgent {
  final KnowledgeBase _kb;

  NeuroAgent(this._kb);

  /// The Main Loop: User Input -> [Stream of Events]
  /// We use async* so we can yield multiple status updates to the UI
  /// before finally yielding the JSON payload.
  Stream<AgentEvent> process(String userQuery) async* {
    try {
      debugPrint("🧠 [NeuroAgent] Starting processing loop for: '$userQuery'");

      // 1. Signal to the UI that we are working
      yield AgentStatus("Consulting Neural Index...");

      // 2. Perform RAG Search (The "Brain")
      debugPrint("🔍 [NeuroAgent] Querying local vector database...");
      final context = await _kb.semanticSearch(userQuery);

      yield AgentStatus("Synthesizing response...");

      // 3. "Think" (Simulated LLM Logic)
      // ----------------------------------------------------------------------
      // PHASE 3 TODO: In the next phase, this hardcoded if/else block will be
      // completely replaced by `mediapipe_genai`. We will pass `context` to
      // Gemma 2B and let the LLM generate the JSON below autonomously!
      // ----------------------------------------------------------------------

      if (context.isEmpty) {
        debugPrint("⚠️ [NeuroAgent] No context found in SQLite.");
        yield AgentMessage(
          "I couldn't find any relevant medical protocols in the local database.",
        );
        return;
      }

      final topResult = context.first;
      debugPrint(
        "🎯 [NeuroAgent] Top context retrieved: ${topResult.substring(0, 30)}...",
      );

      // HEURISTIC: Trigger the GenUI flow based on keywords.
      // if (userQuery.toLowerCase().contains("assess") ||
      //     topResult.contains("Dosage")) {
      //   yield AgentMessage("According to the protocol: $topResult");
      //   yield AgentMessage("I'll open the assessment form now.");

      //   debugPrint("✨ [NeuroAgent] Generating A2UI JSON Payload...");

      //   // --- THE MAGIC MOMENT: Generative UI JSON Payload ---
      //   // This is the strict schema that Flutter will read to build the widgets.
      //   yield AgentUiRequest({
      //     "type": "card",
      //     "child": {
      //       "type": "column",
      //       "children": [
      //         {
      //           "type": "text",
      //           "content": "Malaria Assessment",
      //           "size": 18,
      //           "bold": true,
      //         },
      //         {
      //           "type": "vitals_input", // This matches your Widget Catalog
      //           "fields": ["bp", "hr", "temp"],
      //         },
      //         {
      //           "type": "symptom_selector", // This matches your Widget Catalog
      //         },
      //       ],
      //     },
      //   });
      // } else {
      //   debugPrint("📝 [NeuroAgent] Falling back to standard text response.");
      //   yield AgentMessage("Here is the relevant information:\n$topResult");
      // }



// --- SIMULATED AI ROUTING ---
      final query = userQuery.toLowerCase();

      if (query.contains("malaria") || query.contains("assess")) {
        // SCENARIO 1: Vitals Form
        yield AgentMessage("Opening standard vitals assessment protocol.");
        yield AgentUiRequest({
          "type": "card",
          "child": {
            "type": "column",
            "children": [
              {"type": "text", "content": "Vitals Assessment", "size": 18, "bold": true},
              {"type": "vitals_input", "fields": ["bp", "hr", "temp", "spo2"]}
            ]
          }
        });
      } 
      else if (query.contains("pain") || query.contains("headache")) {
        // SCENARIO 2: Symptom Selector
        yield AgentMessage("Patient reports pain. Please log exact symptoms.");
        yield AgentUiRequest({
          "type": "card",
          "child": {
            "type": "column",
            "children": [
              {"type": "text", "content": "Symptom Logging", "size": 18, "bold": true},
              {"type": "symptom_selector"}
            ]
          }
        });
      }
      else if (query.contains("mri") || query.contains("scan")) {
        // SCENARIO 3: The Hallucination Test
        yield AgentMessage("Attempting to load high-res imaging viewer...");
        yield AgentUiRequest({
          "type": "card",
          "child": {
            // The AI asks for a widget that DOES NOT EXIST in our catalog
            "type": "mri_3d_viewer", 
            "resolution": "high"
          }
        });
      }
      else {
        // SCENARIO 4: Standard Text
        yield AgentMessage("I am monitoring the situation. No forms required yet.");
      }


    } catch (e, stack) {
      debugPrint("❌ [NeuroAgent] Critical Error: $e\n$stack");
      yield AgentError(e.toString());
    }
  }
}
