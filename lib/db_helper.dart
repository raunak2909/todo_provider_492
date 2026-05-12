import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:todo_provider_492/todo_model.dart';

class DBHelper {
  DBHelper._();

  static DBHelper getInstance() => DBHelper._();

  Database? mDB;

  static const String DB_NAME = "todoDB.db";
  static const String TABLE_TODO = "todo";
  static const String COLUMN_TODO_ID = "t_id";
  static const String COLUMN_TODO_TITLE = "t_title";
  static const String COLUMN_TODO_DESC = "t_desc";
  static const String COLUMN_TODO_CREATED_AT = "t_created_at";
  static const String COLUMN_TODO_STATUS = "t_status";

  Future<Database> initDB() async {
    mDB ??= await openDB();
    return mDB!;
  }

  Future<Database> openDB() async {
    Directory appDir = await getApplicationDocumentsDirectory();
    String dbPath = join(appDir.path, DB_NAME);

    return await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) {
        ///create tables here
        db.execute(
          "create table $TABLE_TODO ( $COLUMN_TODO_ID integer primary key autoincrement, $COLUMN_TODO_TITLE text, $COLUMN_TODO_DESC text, $COLUMN_TODO_CREATED_AT text, $COLUMN_TODO_STATUS integer )",
        );
      },
    );
  }

  ///events
  Future<bool> addTodo({required TodoModel newTodo}) async {
    Database db = await initDB();
    int rowsEffected = await db.insert(TABLE_TODO, newTodo.toMap());
    return rowsEffected > 0;
  }

  Future<List<TodoModel>> fetchAllTodo() async {
    Database db = await initDB();
    List<Map<String, dynamic>> mTodo = await db.query(TABLE_TODO);
    List<TodoModel> allTodo = [];
    for (Map<String, dynamic> eachTodo in mTodo) {
      allTodo.add(TodoModel.fromMap(eachTodo));
    }
    return allTodo;
  }

  Future<bool> changeStatus({required bool status, required int id}) async {
    Database db = await initDB();

    int rowsEffected = await db.update(
      TABLE_TODO,
      {COLUMN_TODO_STATUS: status ? 1 : 0},
      where: "$COLUMN_TODO_ID = ?",
      whereArgs: ["$id"],
    );

    return rowsEffected > 0;
  }
}
