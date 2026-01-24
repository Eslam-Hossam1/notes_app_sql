import 'package:notes_app_sql/features/notes/domain/entities/note_entity.dart';

class NoteModel extends NoteEntity {
  NoteModel({
    required super.id,
    required super.title,
    required super.description,
    required super.color,
    required super.date,
  });

  // 1. من Map (Database) إلى Model
  // بنستخدم DateTime.parse عشان نحول الـ String اللي جاي من sqflite لـ DateTime
  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      color: json['color'] as int,
      date: json['date'] as String,
    );
  }

  // 2. من Model إلى Map (Database)
  // بنستخدم toIso8601String عشان نخزن التاريخ كـ String يفهمه الـ SQL
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'color': color,
      'date': date,
    };
  }

  // 3. من Entity إلى Model
  factory NoteModel.fromEntity(NoteEntity entity) {
    return NoteModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      color: entity.color,
      date: entity.date,
    );
  }

  // 4. من Model إلى Entity
  NoteEntity toEntity() {
    return NoteEntity(
      id: id,
      title: title,
      description: description,
      color: color,
      date: date,
    );
  }
}
