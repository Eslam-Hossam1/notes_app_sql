import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app_sql/features/notes/presentation/add_height_space.dart';
import 'package:notes_app_sql/features/notes/presentation/manager/cubit/read_notes_cubit.dart';
import 'package:notes_app_sql/features/notes/presentation/widgets/custome_app_bar.dart';
import 'package:notes_app_sql/features/notes/presentation/widgets/notes_list_view.dart';
import 'package:notes_app_sql/features/search/presentation/view/search_view.dart';

class NotesViewBody extends StatefulWidget {
  const NotesViewBody({super.key});

  @override
  State<NotesViewBody> createState() => _NotesViewBodyState();
}

class _NotesViewBodyState extends State<NotesViewBody> {
  @override
  void initState() {
    BlocProvider.of<ReadNotesCubit>(context).fetchNotes();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Column(
        children: [
          addHieghtSpace(50),
          CustomeAppBar(
            title: "Notes",
            icon: Icons.search,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SearchView()),
            ),
          ),
          addHieghtSpace(12),
          Expanded(
            child: BlocBuilder<ReadNotesCubit, ReadNotesState>(
              builder: (context, state) {
                if (state is ReadNotesLoading) {
                  return Center(child: CircularProgressIndicator());
                }
                return NotesListview(
                  notesList: context.read<ReadNotesCubit>().notes,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
