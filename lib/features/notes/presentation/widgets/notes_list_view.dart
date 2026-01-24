import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app_sql/features/notes/domain/entities/note_entity.dart';
import 'package:notes_app_sql/features/notes/presentation/manager/cubit/read_notes_cubit.dart';
import 'package:notes_app_sql/features/notes/presentation/widgets/note_item.dart';

class NotesListview extends StatelessWidget {
  const NotesListview({super.key, required this.notesList});
  final List<NoteEntity> notesList;
  final List<Color> colors = const [
    Color(0xffFFCD7B),
    Color(0xffE8E897),
    Color(0xff77D6EF),
    Color(0xffD49DDD),
  ];
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReadNotesCubit, ReadNotesState>(
      builder: (context, state) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: ListView.builder(
            itemCount: notesList.length,
            padding: EdgeInsets.zero,
            itemBuilder: (context, index) {
              return NoteItem(note: notesList[index]);
            },
          ),
        );
      },
    );
  }
}
