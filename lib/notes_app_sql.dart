import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:notes_app_sql/core/di/service_locator.dart';
import 'package:notes_app_sql/features/notes/data/notes_data_source/notes_data_source_impl.dart';
import 'package:notes_app_sql/features/notes/presentation/manager/cubit/read_notes_cubit.dart';
import 'package:notes_app_sql/features/notes/presentation/views/edit_note_view.dart'
    show EditNoteView;
import 'package:notes_app_sql/features/notes/presentation/views/notes_view.dart';

class NotesAppSql extends StatelessWidget {
  const NotesAppSql({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ReadNotesCubit(notesDataSource: getIt<NotesDataSourceImpl>()),
      child: MaterialApp(
        theme: ThemeData(
          scaffoldBackgroundColor: Color.fromARGB(255, 44, 43, 44),
          fontFamily: "Poppins",
          brightness: Brightness.dark,
          textTheme: TextTheme(bodyLarge: TextStyle(color: Colors.black)),
        ),
        debugShowCheckedModeBanner: false,
        routes: {
          NotesView.id: (context) => NotesView(),
          EditNoteView.id: (context) => EditNoteView(),
        },
        initialRoute: NotesView.id,
      ),
    );
  }
}
