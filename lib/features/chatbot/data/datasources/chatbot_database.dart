import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class ChatbotDatabase {
  ChatbotDatabase._();

  static final ChatbotDatabase instance = ChatbotDatabase._();

  static const String _databaseName = 'choppacity_chatbot.db';
  static const int _databaseVersion = 1;

  Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    final databasePath = await getDatabasesPath();
    final path = join(databasePath, _databaseName);

    _database = await openDatabase(
      path,
      version: _databaseVersion,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE conversations (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL DEFAULT 'New Chat',
            created_at INTEGER NOT NULL,
            updated_at INTEGER NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE messages (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            conversation_id INTEGER NOT NULL,
            role TEXT NOT NULL CHECK(role IN ('user', 'assistant')),
            content TEXT NOT NULL,
            created_at INTEGER NOT NULL,
            status TEXT NOT NULL DEFAULT 'completed',
            FOREIGN KEY (conversation_id)
              REFERENCES conversations(id)
              ON DELETE CASCADE
          )
        ''');

        await db.execute('''
          CREATE INDEX idx_messages_conversation
          ON messages(conversation_id)
        ''');
      },
    );

    return _database!;
  }
}
