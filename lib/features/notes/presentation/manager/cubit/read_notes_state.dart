part of 'read_notes_cubit.dart';

sealed class ReadNotesState {}

final class ReadNotesInitial extends ReadNotesState {}

final class ReadNotesLoading extends ReadNotesState {}

final class DeleteNoteLoading extends ReadNotesState {
  final int id;
  DeleteNoteLoading(this.id);
}
final class DeleteNoteSuccess extends ReadNotesState {
  final int id;
  DeleteNoteSuccess(this.id);
}
final class DeleteNoteFailure extends ReadNotesState {
  final int id;
  DeleteNoteFailure(this.id);
}

final class ReadNotesSuccess extends ReadNotesState {}

final class ReadNotesFailure extends ReadNotesState {}
