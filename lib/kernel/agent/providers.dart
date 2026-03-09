import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart'; // Required for debugPrint
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:neuropulse/kernel/agent/orchestration/agent_events.dart';
import 'package:neuropulse/kernel/agent/orchestration/neuro_agent.dart';
import 'package:neuropulse/kernel/agent/tools/embedding_service.dart';
import 'package:neuropulse/kernel/data/db/neuro_database.dart';
import 'package:neuropulse/kernel/data/knowledge_base.dart';

// 1. The Database Provider (Singleton)
// Guarantees only one connection to SQLite is ever opened.
final databaseProvider = Provider<NeuroDatabase>((ref) {
  return NeuroDatabase();
});

// 2. The Embedding Service
final embeddingServiceProvider = Provider<EmbeddingService>((ref) {
  return EmbeddingService(Dio());
});

// 3. The Knowledge Base (The RAG Memory)
final knowledgeBaseProvider = Provider<KnowledgeBase>((ref) {
  final db = ref.watch(databaseProvider);
  final embedder = ref.watch(embeddingServiceProvider);
  return KnowledgeBase(db, embedder);
});

// 4. The Agent (The AI Orchestrator)
final agentProvider = Provider<NeuroAgent>((ref) {
  final kb = ref.watch(knowledgeBaseProvider);
  return NeuroAgent(kb);
});

// 5. The Chat State (Immutable UI State)
class ChatState {
  final List<AgentEvent> messages;
  final bool isThinking;

  ChatState({this.messages = const [], this.isThinking = false});

  ChatState copyWith({List<AgentEvent>? messages, bool? isThinking}) {
    return ChatState(
      messages: messages ?? this.messages,
      isThinking: isThinking ?? this.isThinking,
    );
  }
}

// 6. The Chat Controller
class ChatNotifier extends StateNotifier<ChatState> {
  final NeuroAgent _agent;

  ChatNotifier(this._agent) : super(ChatState());

  // NOTE: The obsolete _ingestDemoData was removed. Ingestion is now safely
  // handled by main.dart during the app boot sequence!

  /// Sends a message to the Agent and listens to the resulting stream.
  Future<void> sendMessage(String text) async {
    debugPrint("💬 [Chat] User sent message: $text");

    // 1. Add User Message to the UI immediately and show the loading indicator
    final userMsg = AgentMessage("User: $text");
    state = state.copyWith(
      messages: [...state.messages, userMsg],
      isThinking: true,
    );

    // 2. Stream the Agent's thought process and UI generation
    try {
      // await for automatically listens to every 'yield' from the NeuroAgent
      await for (final event in _agent.process(text)) {
        debugPrint("🤖 [Agent] Emitted event to UI: ${event.runtimeType}");
        state = state.copyWith(messages: [...state.messages, event]);
      }
    } catch (e) {
      debugPrint("❌ [Agent] Stream error: $e");
      state = state.copyWith(
        messages: [...state.messages, AgentError(e.toString())],
      );
    } finally {
      // 3. Close the thinking state when the stream completes
      state = state.copyWith(isThinking: false);
      debugPrint("🛑 [Agent] Processing complete. Waiting for next input.");
    }
  }
}

final chatProvider = StateNotifierProvider<ChatNotifier, ChatState>((ref) {
  final agent = ref.watch(agentProvider);
  return ChatNotifier(agent);
});
