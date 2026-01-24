import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app_sql/core/di/service_locator.dart';
import 'package:notes_app_sql/features/notes/data/notes_data_source/notes_data_source.dart';
import 'package:notes_app_sql/features/notes/data/notes_data_source/notes_data_source_impl.dart';
import 'package:notes_app_sql/features/notes/presentation/manager/cubit/add_note_cubit.dart';
import 'package:notes_app_sql/features/notes/presentation/manager/cubit/read_notes_cubit.dart';
import 'package:notes_app_sql/features/notes/presentation/widgets/add_note_form.dart';

class AddNoteBottomSheet extends StatelessWidget {
  const AddNoteBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddNoteCubit(getIt<NotesDataSourceImpl>()),
      child: Padding(
        padding: EdgeInsets.only(
          right: 16,
          left: 16,
          top: 32,
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: BlocConsumer<AddNoteCubit, AddNoteState>(
          listener: (context, state) {
            if (state is AddNoteSuccess) {
              BlocProvider.of<ReadNotesCubit>(context).fetchNotes();
              Navigator.pop(context);
            }
            if (state is AddNoteFailure) {
              log('add error');
            }
          },
          builder: (context, state) {
            return AbsorbPointer(
              absorbing: state is AddNoteLoading ? true : false,
              child: SingleChildScrollView(child: AddNoteForm()),
            );
          },
        ),
      ),
    );
  }
}
