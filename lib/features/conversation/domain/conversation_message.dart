enum ConversationRole { assistant, user }

enum ConversationMessageType { text, quickReplies, confirmation }

class ConversationMessage {
  const ConversationMessage({
    required this.id,
    required this.role,
    required this.text,
    required this.timestamp,
    this.messageType = ConversationMessageType.text,
  });

  final String id;
  final ConversationRole role;
  final String text;
  final DateTime timestamp;
  final ConversationMessageType messageType;

  bool get isUser => role == ConversationRole.user;
}
