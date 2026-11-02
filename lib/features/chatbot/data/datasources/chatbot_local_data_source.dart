import 'chatbot_database.dart';

class ChatbotLocalDataSource {
  ChatbotLocalDataSource(this._database);

  final ChatbotDatabase _database;

  Future<int> createConversation() async {
    final db = await _database.database;
    final now = DateTime.now().millisecondsSinceEpoch;

    return db.insert('conversations', {
      'title': 'New Chat',
      'created_at': now,
      'updated_at': now,
    });
  }

  Future<int> saveMessage({
    required int conversationId,
    required String role,
    required String content,
    String status = 'completed',
  }) async {
    final db = await _database.database;
    final now = DateTime.now().millisecondsSinceEpoch;

    return db.transaction((txn) async {
      final messageId = await txn.insert('messages', {
        'conversation_id': conversationId,
        'role': role,
        'content': content,
        'created_at': now,
        'status': status,
      });

      await txn.update(
        'conversations',
        {'updated_at': now},
        where: 'id = ?',
        whereArgs: [conversationId],
      );

      return messageId;
    });
  }

  Future<List<Map<String, dynamic>>> getConversations() async {
    final db = await _database.database;

    return db.query('conversations', orderBy: 'updated_at DESC');
  }

  Future<List<Map<String, dynamic>>> getMessages(int conversationId) async {
    final db = await _database.database;

    return db.query(
      'messages',
      where: 'conversation_id = ?',
      whereArgs: [conversationId],
      orderBy: 'created_at ASC, id ASC',
    );
  }

  Future<void> updateConversationTitle({
    required int conversationId,
    required String title,
  }) async {
    final db = await _database.database;

    await db.update(
      'conversations',
      {'title': title, 'updated_at': DateTime.now().millisecondsSinceEpoch},
      where: 'id = ?',
      whereArgs: [conversationId],
    );
  }

  Future<void> deleteConversation(int conversationId) async {
    final db = await _database.database;

    await db.delete(
      'conversations',
      where: 'id = ?',
      whereArgs: [conversationId],
    );
  }

  Future<void> deleteMessage(int messageId) async {
    final db = await _database.database;

    await db.delete('messages', where: 'id = ?', whereArgs: [messageId]);
  }
}
