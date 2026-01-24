import 'package:flutter/material.dart';
import 'package:notes_app_sql/features/notes/domain/entities/note_entity.dart';
import 'package:notes_app_sql/features/notes/presentation/widgets/edit_note_view_body.dart';

class EditNoteView extends StatelessWidget {
  const EditNoteView({super.key});
  static const String id = "EditNoteView";

  @override
  Widget build(BuildContext context) {
    NoteEntity note =
        (ModalRoute.of(context)!.settings.arguments)! as NoteEntity;
    return Scaffold(body: EditNoteViewBody(note: note));
  }
}
