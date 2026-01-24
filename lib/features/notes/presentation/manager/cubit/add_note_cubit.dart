import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app_sql/features/notes/data/notes_data_source/notes_data_source.dart';
import 'package:notes_app_sql/features/notes/domain/entities/note_entity.dart';

part 'add_note_state.dart';

class AddNoteCubit extends Cubit<AddNoteState> {
  AddNoteCubit(this.notesDataSource) : super(AddNoteInitial());
  final NotesDataSource notesDataSource;
  Color color = Color(0xffFF6144);

  Future<void> addNote(NoteEntity note) async {
    note.color = color.value;
    emit(AddNoteLoading());
    try {
      await notesDataSource.addNote(noteEntity: note);
      emit(AddNoteSuccess());
    } catch (e) {
      emit(AddNoteFailure());
    }
  }
}
