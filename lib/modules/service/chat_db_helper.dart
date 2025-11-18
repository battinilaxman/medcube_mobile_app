import 'dart:convert';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class ChatDBHelper {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'chat_messages.db');

    return await openDatabase(
      path,
      version: 2, // 🔺 bump version to trigger onUpgrade for new column
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE messages (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            messageId TEXT,
            channelCid TEXT,
            userId TEXT,
            text TEXT,
            attachments TEXT,   -- ✅ NEW COLUMN
            createdAt TEXT,
            isSynced INTEGER
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('ALTER TABLE messages ADD COLUMN attachments TEXT');
        }
      },
    );
  }

  /// ✅ Save message with attachments (if any)
  static Future<void> insertMessage(Map<String, dynamic> msg) async {
    final db = await database;

    // Convert attachments (List<Attachment>) to JSON if present
    final attachmentsJson = msg['attachments'] is List
        ? jsonEncode(msg['attachments'])
        : msg['attachments']?.toString();

    await db.insert(
  'messages',
  {
    'messageId': msg['messageId'],
    'channelCid': msg['channelCid'],
    'userId': msg['userId'],
    'text': msg['text'],
    'attachments': attachmentsJson,
    'createdAt': msg['createdAt'],
    'isSynced': msg['isSynced'],
  },
  conflictAlgorithm: ConflictAlgorithm.ignore, // 👈 prevents duplicates
);

  }

  /// ✅ Get all messages for a channel
  static Future<List<Map<String, dynamic>>> getMessages(String channelCid) async {
    final db = await database;
    return db.query(
      'messages',
      where: 'channelCid = ?',
      whereArgs: [channelCid],
      orderBy: 'datetime(createdAt) ASC',
    );
  }

  /// ✅ Clear messages for a channel
  static Future<void> clearMessages(String channelCid) async {
    final db = await database;
    await db.delete('messages', where: 'channelCid = ?', whereArgs: [channelCid]);
  }
   /// ✅ delete only one message by messageId
  static Future<void> deleteMessage(String messageId) async {
    final db = await database;
    await db.delete(
      'messages',
      where: 'messageId = ?',
      whereArgs: [messageId],
    );
  }


}
