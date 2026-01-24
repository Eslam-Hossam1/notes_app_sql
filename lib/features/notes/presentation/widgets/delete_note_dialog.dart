import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app_sql/features/notes/domain/entities/note_entity.dart';
import 'package:notes_app_sql/features/notes/presentation/add_height_space.dart';
import 'package:notes_app_sql/features/notes/presentation/manager/cubit/read_notes_cubit.dart';
import 'package:notes_app_sql/features/notes/presentation/widgets/custome_icon_button.dart';

class DeleteNoteDialog extends StatelessWidget {
  const DeleteNoteDialog({super.key, required this.note});
  final NoteEntity note;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 200,
        width: 350,
        decoration: ShapeDecoration(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),
          color: Color(0xff313131),
        ),
        child: Column(
          children: [
            addHieghtSpace(24),
            Text(
              "you realy want to delete this note ?",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            addHieghtSpace(40),
            Row(
              children: [
                Spacer(),
                CustomeIcon(
                  backgroundColor: Colors.green,
                  icon: Icons.cancel,
                  onPresed: () {
                    Navigator.pop(context);
                  },
                ),
                SizedBox(width: 16),
                CustomeIcon(
                  backgroundColor: Colors.red,
                  icon: Icons.delete,
                  onPresed: () {
                    BlocProvider.of<ReadNotesCubit>(
                      context,
                    ).deleteNote(noteEntity: note);
                    BlocProvider.of<ReadNotesCubit>(context).fetchNotes();
                    Navigator.pop(context);
                  },
                ),
                Spacer(),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
