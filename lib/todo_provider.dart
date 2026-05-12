import 'package:flutter/material.dart';
import 'package:todo_provider_492/db_helper.dart';
import 'package:todo_provider_492/todo_model.dart';

class TodoProvider extends ChangeNotifier{
  DBHelper dbHelper;
  TodoProvider({required this.dbHelper});

  ///state
  List<TodoModel> _allTodo = [];

  List<TodoModel> getTodo() => _allTodo;

  ///events
  addTodo({required TodoModel newTodo}) async {
    bool isAdded = await dbHelper.addTodo(newTodo: newTodo);
    if(isAdded){
      fetchInitialTodo();
    }
  }

  fetchInitialTodo() async {
    _allTodo = await dbHelper.fetchAllTodo();
    notifyListeners();
  }

  changeStatus({required bool status, required int id}) async {
   bool isStatusChanged = await dbHelper.changeStatus(status: status, id: id);
   if(isStatusChanged){
     fetchInitialTodo();
   }
  }


  ///update todo
  ///delete todo
  ///add priority
  ///filter todo on the basis of completed/pending
  ///filter todo on the basis of high/med/low priority

}