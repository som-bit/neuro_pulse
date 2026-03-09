import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:neuropulse/kernel/agent/providers.dart';
import 'ui/screens/chat_screen.dart';

void main() {
  // 1. NATIVE BINDING INITIALIZATION
  // Crucial for apps using FFI (like our SQLite-vec setup).
  // This ensures the Flutter engine is fully awake and ready to talk
  // to native C/C++ channels before any Dart UI code runs.
  WidgetsFlutterBinding.ensureInitialized();

  debugPrint("🚀 [Boot] Flutter binding initialized.");

  // 2. STATE MANAGEMENT ROOT
  // ProviderScope is the "Nervous System" container. It holds the state
  // of all Riverpod providers (our LLM agent, DB connections, etc.)
  // for the entire lifecycle of the app.
  runApp(const ProviderScope(child: NeuroPulseApp()));
}

// We use a ConsumerStatefulWidget instead of a StatelessWidget because
// we need to trigger a one-time async event (seeding the DB) exactly
// once when the app boots up, which requires initState.
class NeuroPulseApp extends ConsumerStatefulWidget {
  const NeuroPulseApp({super.key});

  @override
  ConsumerState<NeuroPulseApp> createState() => _NeuroPulseAppState();
}

class _NeuroPulseAppState extends ConsumerState<NeuroPulseApp> {
  @override
  void initState() {
    super.initState();
    debugPrint("🧠 [Boot] Waking up NeuroPulse Agent...");
    // Trigger the database seeding asynchronously without blocking the UI render
    _seedKnowledge();
  }

  /// Bootstraps the local Retrieval-Augmented Generation (RAG) database.
  /// In a production environment, this would likely download a bundled JSON/CSV
  /// of protocols and ingest them if the database is empty.
  Future<void> _seedKnowledge() async {
    try {
      debugPrint("📚 [RAG] Connecting to Knowledge Base...");

      // ref.read accesses the provider once without listening for future updates.
      // We just need the instance to call a method on it.
      final kb = ref.read(knowledgeBaseProvider);

      // We pass a document ID and the raw text. The KnowledgeBase class
      // will handle chunking this text and turning it into a 768-dimensional vector.
      await kb.ingest(
        'protocol_demo',
        'Malaria Protocol: Assess Vitals (BP, HR, Temp) and check for fever.',
      );

      debugPrint(
        "✅ [RAG] Demo medical protocol successfully embedded and stored.",
      );
    } catch (e, stackTrace) {
      debugPrint("❌ [RAG] CRITICAL: Failed to seed local knowledge base: $e");
      debugPrint(stackTrace.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
   
   
    // return MaterialApp(
    //   debugShowCheckedModeBanner: false,
    //   title: 'NeuroPulse',
    //   // Using Material 3 color schemes for automatic dark/light mode handling
    //   theme: ThemeData(
    //     colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
    //     useMaterial3: true,
    //   ),
    //   // The entry point to our Generative UI
    //   home: ChatScreen(),
    // );
  
  
  
return MaterialApp(
      title: 'NeuroPulse',
      themeMode: ThemeMode.dark, // Force Dark Mode
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A), // Premium Deep Slate
        colorScheme: ColorScheme.fromSeed(
          brightness: Brightness.dark,
          seedColor: Colors.tealAccent,
        ),
        useMaterial3: true,
      ),
      home:  ChatScreen(), 
    );


  
  }
}
