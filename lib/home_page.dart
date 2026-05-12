import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_provider_492/add_todo_page.dart';
import 'package:todo_provider_492/todo_model.dart';
import 'package:todo_provider_492/todo_provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  void initState() {
    super.initState();
    context.read<TodoProvider>().fetchInitialTodo();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('My Todo')),
      body: Consumer<TodoProvider>(builder: (_, provider, _) {
        List<TodoModel> mTodo = provider.getTodo();

        return mTodo.isNotEmpty
            ? ListView.builder(
          itemCount: mTodo.length,
            itemBuilder: (_, index){
              return CheckboxListTile(
                controlAffinity: ListTileControlAffinity.leading,
                value: mTodo[index].status,
                onChanged: (value){
                  provider.changeStatus(status: value ?? false, id: mTodo[index].id!);
                },
                title: Text(mTodo[index].title, style: TextStyle(
                  color: mTodo[index].status ? Colors.grey : Colors.black,
                  decoration: mTodo[index].status ? TextDecoration.lineThrough : null,
                  decorationColor: mTodo[index].status ? Colors.grey : Colors.black,
                ),),
                subtitle: Text(mTodo[index].desc, style: TextStyle(
                  color: mTodo[index].status ? Colors.grey : Colors.black,
                  decoration: mTodo[index].status ? TextDecoration.lineThrough : null,
                  decorationColor: mTodo[index].status ? Colors.grey : Colors.black,
                ),),
              );
        })
            : Center(
          child: Text('No Todos yet!!'),
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddTodoPage()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
