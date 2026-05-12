import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_provider_492/todo_model.dart';
import 'package:todo_provider_492/todo_provider.dart';

class AddTodoPage extends StatelessWidget {
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Todo')),
      body: Padding(
        padding: const EdgeInsets.all(11.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: 'Enter your title here..',
                labelText: "Title",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 11),
            TextField(
              controller: descController,
              maxLines: 5,
              decoration: InputDecoration(
                alignLabelWithHint: true,
                labelText: 'Description',
                hintText: 'Enter your description here..',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 11),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  onPressed: () {
                    context.read<TodoProvider>().addTodo(
                      newTodo: TodoModel(
                        status: false,
                        title: titleController.text,
                        desc: descController.text,
                        createdAt: DateTime.now().millisecondsSinceEpoch,
                      ),
                    );

                    Navigator.pop(context);
                  },
                  child: Text('Save'),
                ),
                SizedBox(width: 11),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('Cancel'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
