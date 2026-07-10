// DatabaseHelper
// Menerapkan konsep penyimpanan data lokal (Local Storage) menggunakan
// package sqflite, serta Singleton Pattern agar hanya ada satu koneksi
// database yang aktif di seluruh aplikasi.

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/note.dart';

class DatabaseHelper {
  // Singleton pattern
  static final DatabaseHelper instance = DatabaseHelper._internal();
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), 'catatanku.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE notes (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            content TEXT NOT NULL,
            category TEXT NOT NULL,
            createdAt TEXT NOT NULL,
            isPinned INTEGER NOT NULL DEFAULT 0
          )
        ''');
      },
    );
  }

  // CREATE
  Future<int> insertNote(Note note) async {
    final db = await database;
    return await db.insert('notes', note.toMap());
  }

  // READ semua catatan (pinned dulu, lalu terbaru)
  Future<List<Note>> getAllNotes() async {
    final db = await database;
    final result = await db.query(
      'notes',
      orderBy: 'isPinned DESC, createdAt DESC',
    );
    return result.map((map) => Note.fromMap(map)).toList();
  }

  // READ dengan pencarian judul/isi
  Future<List<Note>> searchNotes(String keyword) async {
    final db = await database;
    final result = await db.query(
      'notes',
      where: 'title LIKE ? OR content LIKE ?',
      whereArgs: ['%$keyword%', '%$keyword%'],
      orderBy: 'isPinned DESC, createdAt DESC',
    );
    return result.map((map) => Note.fromMap(map)).toList();
  }

  // UPDATE
  Future<int> updateNote(Note note) async {
    final db = await database;
    return await db.update(
      'notes',
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  // DELETE
  Future<int> deleteNote(int id) async {
    final db = await database;
    return await db.delete('notes', where: 'id = ?', whereArgs: [id]);
  }
}
