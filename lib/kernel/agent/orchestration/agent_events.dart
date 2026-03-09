/// The base class for anything the Agent emits.
abstract class AgentEvent {}

/// 1. Status Update (e.g., "Searching database...", "Thinking...")
class AgentStatus extends AgentEvent {
  final String message;
  AgentStatus(this.message);
}

/// 2. Text Response (The actual chat answer)
class AgentMessage extends AgentEvent {
  final String text;
  AgentMessage(this.text);
}

/// 3. GenUI Request (The Agent asking the App to render a screen)
class AgentUiRequest extends AgentEvent {
  final Map<String, dynamic> schema;
  AgentUiRequest(this.schema);
}

/// 4. Error
class AgentError extends AgentEvent {
  final String message;
  AgentError(this.message);
}