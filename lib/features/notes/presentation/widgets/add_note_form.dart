import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:notes_app_sql/constants.dart';
import 'package:notes_app_sql/features/notes/domain/entities/note_entity.dart';
import 'package:notes_app_sql/features/notes/presentation/add_height_space.dart';
import 'package:notes_app_sql/features/notes/presentation/manager/cubit/add_note_cubit.dart';
import 'package:notes_app_sql/features/notes/presentation/manager/cubit/read_notes_cubit.dart';
import 'package:notes_app_sql/features/notes/presentation/widgets/CustomeTextField.dart';
import 'package:notes_app_sql/features/notes/presentation/widgets/color_list_view.dart';
import 'package:notes_app_sql/features/notes/presentation/widgets/custome_bottom_sheet_button.dart';

class AddNoteForm extends StatefulWidget {
  const AddNoteForm({super.key});

  @override
  State<AddNoteForm> createState() => _AddNoteFormState();
}

class _AddNoteFormState extends State<AddNoteForm> {
  GlobalKey<FormState> formKey = GlobalKey();
  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;
  String? title, subTitle;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      autovalidateMode: autoValidateMode,
      child: Column(
        children: [
          CustomeTextfield(
            onSaved: (value) {
              title = value;
            },
            hint: "Title",
            borderColor: kPrimaryColor,
            maxLines: 1,
          ),
          addHieghtSpace(32),
          CustomeTextfield(
            onSaved: (value) {
              subTitle = value;
            },
            hint: "content",
            maxLines: 5,
            borderColor: kPrimaryColor,
          ),
          addHieghtSpace(16),
          ColorListView(),
          addHieghtSpace(16),
          CustomeBottomSheetButton(
            onTap: () async {
              if (formKey.currentState!.validate()) {
                formKey.currentState!.save();
                NoteEntity noteEntity = NoteEntity(
                  id: 0,
                  title: title!,
                  description: subTitle!,
                  date: getDate(),
                  color: Colors.blue.toARGB32(),
                );
                await BlocProvider.of<AddNoteCubit>(
                  context,
                ).addNote(noteEntity);
              } else {
                autoValidateMode = AutovalidateMode.always;
                setState(() {});
              }
            },
          ),
          SizedBox(height: 16),
        ],
      ),
    );
  }

  String getDate() {
    DateTime now = DateTime.now();
    String formattedDate = DateFormat('yyyy-MM-dd').format(now);
    return formattedDate;
  }
}
