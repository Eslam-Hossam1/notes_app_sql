import 'package:notes_app_sql/features/notes/domain/entities/note_entity.dart';

abstract interface class NotesDataSource {
  Future<bool> addNote({required NoteEntity noteEntity});
  Future<bool> deleteNote({required NoteEntity noteEntity});
  Future<List<NoteEntity>> readNotes();
  Future<bool> editNote({required NoteEntity noteEntity});
  Future<List<NoteEntity>> searchNotes({required String searchAbout});
}
