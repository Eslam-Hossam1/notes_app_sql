class NotesTable {
  static const String tableName = 'notes';

  // أسماء الأعمدة
  static const String colId = 'id';
  static const String colTitle = 'title';
  static const String colDescription = 'description';
  static const String colDate = 'date';
  static const String color = 'color';

  // نص إنشاء الجدول (CREATE TABLE)
  static const String createTable =
      '''
    CREATE TABLE $tableName (
      $colId INTEGER PRIMARY KEY AUTOINCREMENT,
      $colTitle TEXT NOT NULL,
      $colDescription TEXT NOT NULL,
      $color INT NOT NULL,
      $colDate TEXT NOT NULL
    )
  ''';
}
