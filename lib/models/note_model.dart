class NoteModel {
  final int id;
  final String title;
  final String content;
  final String subject; // المادة الدراسية (رياضيات، علوم، لغة عربية...)
  final DateTime createdAt;
  final int colorValue; // لون البطاقة

  NoteModel({
    required this.id,
    required this.title,
    required this.content,
    required this.subject,
    required this.createdAt,
    required this.colorValue,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'subject': subject,
      'createdAt': createdAt.toIso8601String(),
      'colorValue': colorValue,
    };
  }

  factory NoteModel.fromMap(Map<dynamic, dynamic> map) {
    return NoteModel(
      id: map['id'] as int,
      title: map['title'] as String,
      content: map['content'] as String,
      subject: map['subject'] as String,
      createdAt: DateTime.parse(map['createdAt'] as String),
      colorValue: map['colorValue'] as int,
    );
  }
}