import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../kernel/agent/providers.dart';
import '../../kernel/agent/orchestration/agent_events.dart';
import '../gen_ui/widget_catalog.dart';

class ChatScreen extends ConsumerWidget {
  final TextEditingController _controller = TextEditingController();

  ChatScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chatState = ref.watch(chatProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('NeuroPulse CDSS', style: TextStyle(fontWeight: FontWeight.w600)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: chatState.messages.length,
              itemBuilder: (context, index) {
                final msg = chatState.messages[index];
                return _buildMessageBubble(msg);
              },
            ),
          ),
          if (chatState.isThinking)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: LinearProgressIndicator(
                backgroundColor: Colors.white.withOpacity(0.1),
                color: Colors.tealAccent,
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Ask NeuroPulse...',
                      hintStyle: TextStyle(color: Colors.white.withOpacity(0.4)),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.05),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  backgroundColor: Colors.tealAccent.withOpacity(0.2),
                  radius: 24,
                  child: IconButton(
                    icon: const Icon(Icons.send, color: Colors.tealAccent),
                    onPressed: () {
                      if (_controller.text.isNotEmpty) {
                        ref.read(chatProvider.notifier).sendMessage(_controller.text);
                        _controller.clear();
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(AgentEvent event) {
    if (event is AgentStatus) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Text(
            event.message,
            style: TextStyle(color: Colors.white.withOpacity(0.5), fontSize: 12, fontStyle: FontStyle.italic),
          ),
        ),
      );
    } else if (event is AgentMessage) {
      final isUser = event.text.startsWith("User:");
      return Align(
        alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 6),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            // User gets a subtle teal tint, Agent gets a frosted dark glass look
            color: isUser ? Colors.tealAccent.withOpacity(0.15) : Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(16),
              topRight: const Radius.circular(16),
              bottomLeft: Radius.circular(isUser ? 16 : 4),
              bottomRight: Radius.circular(isUser ? 4 : 16),
            ),
            border: Border.all(
              color: isUser ? Colors.tealAccent.withOpacity(0.3) : Colors.white.withOpacity(0.1),
            ),
          ),
          child: Text(
            event.text.replaceAll("User: ", ""),
            style: TextStyle(
              color: isUser ? Colors.tealAccent.shade100 : Colors.white, 
              fontSize: 15,
              height: 1.4,
            ),
          ),
        ),
      );
    } else if (event is AgentUiRequest) {
      // THE GENUI MAGIC: Updated to match the dark theme
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          // A very subtle glow behind the generated UI
          boxShadow: [
            BoxShadow(
              color: Colors.tealAccent.withOpacity(0.05),
              blurRadius: 20,
              spreadRadius: 2,
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 8.0, bottom: 8.0),
              child: Row(
                children: [
                  const Icon(Icons.auto_awesome, size: 14, color: Colors.tealAccent),
                  const SizedBox(width: 6),
                  Text(
                    "GENERATED INTERFACE", 
                    style: TextStyle(fontSize: 10, color: Colors.tealAccent.withOpacity(0.8), letterSpacing: 1.2, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            WidgetCatalog.buildFromSchema(event.schema),
          ],
        ),
      );
    } else if (event is AgentError) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Text("❌ Error: ${event.message}", style: const TextStyle(color: Colors.redAccent)),
      );
    }
    return const SizedBox.shrink();
  }
}