import 'package:get_it/get_it.dart';
import 'package:notes_app_sql/core/services/local_database_service/local_sql_database_service.dart';

final getIt = GetIt.instance;
Future<void> setupServiceLocator() async {
  await _setupLocalDatabase();
}

Future<void> _setupLocalDatabase() async {
  getIt.registerSingleton<LocalSqlDatabaseService>(LocalSqlDatabaseService());
}
