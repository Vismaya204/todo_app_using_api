import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo_app_using_api/controller/todo_controller.dart';

class Home extends StatefulWidget {
  

   Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}


class _HomeState extends State<Home> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<TodoController>(context, listen: false).fetchprovider(),
    );
  }
  final TextEditingController _controller = TextEditingController();
  int? _editingId;
  bool? _editingCompleted;
  int? _editingUserId;
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TodoController>(context);

    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue,title: const Text("Todo App",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),)),
      body: provider.isload
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(controller: _controller,
                        
                          decoration: InputDecoration(
                            hintText: "Enter todo",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      if (_editingId != null) ...[
                        IconButton(
                          onPressed: () {
                            // cancel editing
                            setState(() {
                              _editingId = null;
                              _editingCompleted = null;
                              _editingUserId = null;
                              _controller.clear();
                            });
                          },
                          icon: const Icon(Icons.close,color: Colors.red,),
                        ),
                        const SizedBox(width: 6),
                      ],
                      CircleAvatar(
                        child: IconButton(
                          onPressed: () {
                            final text = _controller.text.trim();
                            if (text.isEmpty) return;
                            if (_editingId != null) {
                              // update existing todo
                              provider.updateTodo(
                                _editingId!,
                                text,
                                _editingCompleted ?? false,
                                _editingUserId ?? 1,
                              );
                              // clear editing state
                              setState(() {
                                _editingId = null;
                                _editingCompleted = null;
                                _editingUserId = null;
                              });
                              _controller.clear();
                            } else {
                              // add new todo
                              provider.addTodo(text, false, 1);
                              _controller.clear();
                            }
                          },
                          icon: Icon(_editingId != null ? Icons.check : Icons.add),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: provider.todos.length,
                    itemBuilder: (context, index) {
                      final todo = provider.todos[index];
                      return ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        title: Text(todo.todo),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () {
                                provider.deletetodo(todo.id);
                              },
                              icon: const Icon(Icons.delete,color: Colors.red,),
                            ),
                            const SizedBox(width: 10),
                            IconButton(
                              onPressed: () {
                                // populate the TextField for in-place editing
                                setState(() {
                                  _editingId = todo.id;
                                  _editingCompleted = todo.completed;
                                  _editingUserId = todo.userId;
                                  _controller.text = todo.todo;
                                });
                              },
                              icon: const Icon(Icons.edit,color: Colors.green,),
                            ),
                          ],
                        ),

                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
