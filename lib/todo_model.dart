import 'package:todo_provider_492/db_helper.dart';

class TodoModel {
  int? id;
  bool status;
  String title, desc;
  int createdAt;

  TodoModel({
    this.id,
    required this.status,
    required this.title,
    required this.desc,
    required this.createdAt,
  });

  ///fromMap
  factory TodoModel.fromMap(Map<String, dynamic> map) {
    return TodoModel(
      id: map[DBHelper.COLUMN_TODO_ID],
      status: map[DBHelper.COLUMN_TODO_STATUS] == 1 ? true : false,
      title: map[DBHelper.COLUMN_TODO_TITLE],
      desc: map[DBHelper.COLUMN_TODO_DESC],
      createdAt: int.parse(map[DBHelper.COLUMN_TODO_CREATED_AT]),
    );
  }

  ///toMap
  Map<String, dynamic> toMap() {
    return {
      DBHelper.COLUMN_TODO_TITLE : title,
      DBHelper.COLUMN_TODO_DESC : desc,
      DBHelper.COLUMN_TODO_CREATED_AT : createdAt.toString(),
      DBHelper.COLUMN_TODO_STATUS : status ? 1 : 0,
    };
  }
}
