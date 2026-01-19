import 'package:flutter/material.dart';
import 'package:todo_app_using_api/api/todo_api.dart';
import 'package:todo_app_using_api/model/todo_model.dart';

class TodoController extends ChangeNotifier{
 final List<Todo>_todos=[];
 final TodoApi _todoApi=TodoApi();
bool _isload=true;
List<Todo> get todos =>_todos;
bool get isload =>_isload;
Future<void> fetchprovider()async{
  _isload=true;
  notifyListeners();
  try{
    final fetchtodo=await _todoApi.fetchtodos();
    _todos.clear();
    _todos.addAll(fetchtodo);
  }catch(e){
    if (e.toString() != null) {
      print("Error fetching todos: $e");
    }
  }
  _isload=false;
  notifyListeners();



}
 Future<void> addTodo(String title, bool completed, int userId) async {
  try {
    final newTodo = await _todoApi.addtodo(title, completed, userId);
    _todos.insert(0, newTodo); 
    debugPrint("New Todo Added: ${newTodo.toJson()}");
    notifyListeners();
  } catch (e) {
    debugPrint("Error adding todo: $e");
  }
}Future<void> deletetodo(int id) async {
  try {
    await _todoApi.deletetodo(id);
    _todos.removeWhere((todo) => todo.id == id);
    notifyListeners();
  } catch (e) {
    print("Error deleting todo: $e");
  }
}
Future<void> updateTodo(int id, String title, bool completed, int userId) async {
  try {
    final updated = await _todoApi.updatetodo(id, title, completed, userId);
    final index = _todos.indexWhere((todo) => todo.id == id);
    if (index != -1) {
      _todos[index] = updated;
      debugPrint("Updated Todo: ${updated.toJson()}");
      
      notifyListeners();
    }
  } catch (e) {
    debugPrint("Error updating todo: $e");
  }
}
}