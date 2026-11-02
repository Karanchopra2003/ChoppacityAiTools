abstract class ChatbotRepository {
  Future<String> sendMessage(
    String message, {
    required List<Map<String, String>> history,
  });

  Stream<String> streamMessage(
    String message, {
    required List<Map<String, String>> history,
  });
}
