import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app_sql/features/notes/domain/entities/note_entity.dart';
import 'package:notes_app_sql/features/search/presentation/manager/cubit/search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitial());
  void searchNotes(String query, List<NoteEntity> notesList) {
    if (query.isEmpty) {
      emit(SearchInitial());
    } else {
      final List<NoteEntity> filteredNotes = notesList
          .where(
            (note) =>
                note.title.toLowerCase().contains(query.toLowerCase()) ||
                note.description.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
      if (filteredNotes.isEmpty) {
        emit(SearchEmptyResult());
      } else {
        emit(SearchResult(filteredNotes));
      }
    }
  }
}
