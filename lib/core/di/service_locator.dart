import 'package:get_it/get_it.dart';
import 'package:notes_app_sql/core/services/local_database_service/local_sql_database_service.dart';
import 'package:notes_app_sql/features/notes/data/notes_data_source/notes_data_source_impl.dart';

final getIt = GetIt.instance;
Future<void> setupServiceLocator() async {
  await _setupLocalDatabase();
  await _setupNotesDataSource();
}

Future<void> _setupNotesDataSource() async {
  getIt.registerSingleton<NotesDataSourceImpl>(
    NotesDataSourceImpl(
      localSqlDatabaseService: getIt<LocalSqlDatabaseService>(),
    ),
  );
}

Future<void> _setupLocalDatabase() async {
  getIt.registerSingleton<LocalSqlDatabaseService>(LocalSqlDatabaseService());
}
