import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app_sql/features/notes/data/notes_data_source/notes_data_source.dart';
import 'package:notes_app_sql/features/notes/domain/entities/note_entity.dart';

part 'read_notes_state.dart';

class ReadNotesCubit extends Cubit<ReadNotesState> {
  final NotesDataSource notesDataSource;
  ReadNotesCubit({required this.notesDataSource}) : super(ReadNotesInitial());
  List<NoteEntity> notes = [];
  Future<void> fetchNotes() async {
    emit(ReadNotesLoading());
    try {
      notes = await notesDataSource.readNotes();
      emit(ReadNotesSuccess());
    } catch (e) {
      emit(ReadNotesFailure());
    }
  }

  Future<void> deleteNote({required NoteEntity noteEntity}) async {
    emit(DeleteNoteLoading(noteEntity.id!));
    try {
      await notesDataSource.deleteNote(noteEntity: noteEntity);
      emit(DeleteNoteSuccess(noteEntity.id!));
    } catch (e) {
      emit(DeleteNoteFailure(noteEntity.id!));
    }
  }

  Future<void> editNote({required NoteEntity noteEntity}) async {
    await notesDataSource.editNote(noteEntity: noteEntity);
  }
}
