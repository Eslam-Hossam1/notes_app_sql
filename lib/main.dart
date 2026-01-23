import 'package:flutter/material.dart';
import 'package:notes_app_sql/core/di/service_locator.dart';
import 'package:notes_app_sql/notes_app_sql.dart';

Future<void> main()async {
  await setupServiceLocator();
  runApp(const NotesAppSql());
}
