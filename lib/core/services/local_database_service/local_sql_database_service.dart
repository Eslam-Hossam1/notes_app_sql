import 'dart:developer';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class LocalSqlDatabaseService {
  static Database? _db;
  static const int _version = 1;
  static const String _databaseFileName = "app_database.db";

  // Singleton Pattern
  static final LocalSqlDatabaseService _instance = LocalSqlDatabaseService._();
  LocalSqlDatabaseService._();
  factory LocalSqlDatabaseService() => _instance;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    String databasePath = await getDatabasesPath();
    String path = join(databasePath, _databaseFileName);

    return await openDatabase(
      path,
      version: _version,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  // إنشاء الجداول
  Future<void> _onCreate(Database db, int version) async {
    log('Creating database with version $version');
    await db.execute('''
      CREATE TABLE notes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT,
        color TEXT,
        date TEXT
      )
    ''');
  }

  // تحديث قاعدة البيانات
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    log('Upgrading database from $oldVersion to $newVersion');
    // مثال: إضافة عمود جديد إذا تغير الإصدار
    // if (oldVersion < 2) {
    //    await db.execute('ALTER TABLE notes ADD COLUMN new_col TEXT');
    // }
  }

  // --- عمليات القراءة (Read) ---

  // جلب كل البيانات من جدول معين
  Future<List<Map<String, dynamic>>> selectAll({required String table}) async {
    final dbClient = await db;
    return await dbClient.query(table);
  }

  // جلب بيانات محددة باستخدام شرط (مثالي للبحث)
  Future<List<Map<String, dynamic>>> select({
    required String table,
    String? where,
    List<Object?>? whereArgs,
  }) async {
    final dbClient = await db;
    return await dbClient.query(table, where: where, whereArgs: whereArgs);
  }

  // --- عمليات الكتابة والتعديل (Write/Update/Delete) ---

  // إضافة سجل جديد
  Future<int> insert({
    required String table,
    required Map<String, dynamic> row,
  }) async {
    final dbClient = await db;
    return await dbClient.insert(
      table,
      row,
      conflictAlgorithm:
          ConflictAlgorithm.replace, // يستبدل السجل إذا تكرر الـ ID
    );
  }

  // تحديث سجل موجود
  Future<int> update({
    required String table,
    required Map<String, dynamic> row,
    required String where,
    List<Object?>? whereArgs,
  }) async {
    final dbClient = await db;
    return await dbClient.update(
      table,
      row,
      where: where,
      whereArgs: whereArgs,
    );
  }

  // حذف سجل
  Future<int> delete({
    required String table,
    required String where,
    List<Object?>? whereArgs,
  }) async {
    final dbClient = await db;
    return await dbClient.delete(table, where: where, whereArgs: whereArgs);
  }

  // --- العمليات اليدوية (Raw SQL) ---

  Future<List<Map<String, dynamic>>> rawSelect(
    String sql, [
    List<Object?>? args,
  ]) async {
    final dbClient = await db;
    return await dbClient.rawQuery(sql, args);
  }

  // مسح قاعدة البيانات بالكامل
  Future<void> myDeleteDatabase() async {
    String databasePath = await getDatabasesPath();
    String path = join(databasePath, _databaseFileName);
    await deleteDatabase(path);
    _db = null; // إعادة تعيين الـ instance
    log('Database Deleted');
  }
}
