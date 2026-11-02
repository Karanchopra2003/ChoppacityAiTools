class ChatMessage {
  const ChatMessage({
    required this.message,
    required this.isUser,
    this.status = 'completed',
  });

  final String message;
  final bool isUser;
  final String status;
}
