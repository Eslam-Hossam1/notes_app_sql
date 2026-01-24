import 'package:notes_app_sql/features/notes/domain/entities/note_entity.dart';

class SearchState {}

final class SearchInitial extends SearchState {}

final class SearchResult extends SearchState {
  final List<NoteEntity> notesList;
  SearchResult(this.notesList);
}

final class SearchEmptyResult extends SearchState {}
