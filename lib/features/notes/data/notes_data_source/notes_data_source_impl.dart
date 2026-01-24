import 'dart:developer';

import 'package:notes_app_sql/core/services/local_database_service/local_sql_database_service.dart';
import 'package:notes_app_sql/features/notes/data/models/note_model.dart';
import 'package:notes_app_sql/features/notes/data/notes_data_source/notes_data_source.dart';
import 'package:notes_app_sql/features/notes/data/table/notes_table.dart';
import 'package:notes_app_sql/features/notes/domain/entities/note_entity.dart';

class NotesDataSourceImpl implements NotesDataSource {
  final LocalSqlDatabaseService localSqlDatabaseService;
  static int increatementalId = 0;
  NotesDataSourceImpl({required this.localSqlDatabaseService});

  @override
  Future<bool> addNote({required NoteEntity noteEntity}) async {
    try {
      NoteModel noteModel = NoteModel.fromEntity(noteEntity);
      noteModel.id = increatementalId++;
      await localSqlDatabaseService.insert(
        table: NotesTable.tableName,
        row: noteModel.toJson(),
      );
    } on Exception catch (e) {
      log(e.toString());
      return false;
    }
    return true;
  }

  @override
  Future<bool> deleteNote({required NoteEntity noteEntity}) async {
    try {
      await localSqlDatabaseService.delete(
        table: NotesTable.tableName,
        where: '${NotesTable.colId} = ${noteEntity.id}',
      );
    } on Exception catch (e) {
      log(e.toString());
      return false;
    }
    return true;
  }

  @override
  Future<bool> editNote({required NoteEntity noteEntity}) async {
    try {
      NoteModel noteModel = NoteModel.fromEntity(noteEntity);
      await localSqlDatabaseService.update(
        table: NotesTable.tableName,
        where: '${NotesTable.colId} = ${noteEntity.id}',
        row: noteModel.toJson(),
      );
    } on Exception catch (e) {
      log(e.toString());
      return false;
    }
    return true;
  }

  @override
  Future<List<NoteEntity>> readNotes() async {
    List<NoteEntity> notes;
    try {
      final allNotesJson = await localSqlDatabaseService.selectAll(
        table: NotesTable.tableName,
      );
      notes = allNotesJson.map((e) => NoteModel.fromJson(e)).toList();
    } on Exception catch (e) {
      log(e.toString());
      return [];
    }
    return notes;
  }

  @override
  Future<List<NoteEntity>> searchNotes({required String searchAbout}) async {
    try {
      // الآن select تعيد List وليس int
      final List<Map<String, dynamic>>
      searchResultsJson = await localSqlDatabaseService.select(
        table: NotesTable.tableName,
        where:
            '${NotesTable.colTitle} LIKE ? OR ${NotesTable.colDescription} LIKE ?',
        whereArgs: ['%$searchAbout%', '%$searchAbout%'],
      );

      // الآن الـ map ستعمل بدون أخطاء
      return searchResultsJson
          .map((e) => NoteModel.fromJson(e).toEntity())
          .toList();
    } catch (e) {
      log("Search Error: ${e.toString()}");
      return [];
    }
  }
}
