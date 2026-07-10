// Model Note
// Menerapkan konsep OOP pada Dart: class, constructor, encapsulation,
// factory constructor, dan method (fromMap/toMap) untuk konversi data.

class Note {
  final int? id;
  final String title;
  final String content;
  final String category; // Penting, Kuliah, Pribadi, Lainnya
  final DateTime createdAt;
  bool isPinned;

  Note({
    this.id,
    required this.title,
    required this.content,
    required this.category,
    required this.createdAt,
    this.isPinned = false,
  });

  // Factory constructor: membuat objek Note dari Map (hasil query database)
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] as int?,
      title: map['title'] as String,
      content: map['content'] as String,
      category: map['category'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String),
      isPinned: (map['isPinned'] as int) == 1,
    );
  }

  // Konversi objek Note menjadi Map agar bisa disimpan ke SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'category': category,
      'createdAt': createdAt.toIso8601String(),
      'isPinned': isPinned ? 1 : 0,
    };
  }

  // copyWith: pola umum untuk membuat salinan objek dengan beberapa
  // perubahan nilai (menerapkan konsep immutability)
  Note copyWith({
    int? id,
    String? title,
    String? content,
    String? category,
    DateTime? createdAt,
    bool? isPinned,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      isPinned: isPinned ?? this.isPinned,
    );
  }
}
