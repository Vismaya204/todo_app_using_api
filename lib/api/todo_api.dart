import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:todo_app_using_api/model/todo_model.dart';

class TodoApi {
  Future<List<Todo>> fetchtodos() async {
    final response = await http.get(Uri.parse("https://dummyjson.com/todos"));
    if (response.statusCode == 200) {
      final jsondata = json.decode(response.body);
      final tododata = Empty.fromJson(jsondata);
      return tododata.todos;
    } else {
      throw Exception("failed to load${response.statusCode}");
    }
  }Future<Todo> addtodo(String todo, bool completed, int userId) async {
    final response = await http.post(
      Uri.parse("https://dummyjson.com/todos/add"),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'todo': todo,
        'completed': completed,
        'userId': userId,
      }),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      final jsondata = json.decode(response.body);
      return Todo.fromJson(jsondata);
    } else {
      throw Exception("failed to add todo${response.statusCode}");
    }
  }  Future<Todo> updatetodo(int id, String todo, bool completed, int userId) async {
    final response = await http.put(
      Uri.parse("https://dummyjson.com/todos/$id"),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'todo': todo,
        'completed': completed,
        'userId': userId,
      }),
    );
    if (response.statusCode == 200) {
      final jsondata = json.decode(response.body);
      return Todo.fromJson(jsondata);
    } else {
      throw Exception("failed to update todo${response.statusCode}");
    }
  } Future<void> deletetodo(int id) async {
    final response = await http.delete(
      Uri.parse("https://dummyjson.com/todos/$id"),
    );
    if (response.statusCode == 200) {
      print("Todo deleted successfully");
    } else {
      throw Exception("failed to delete todo${response.statusCode}");
    }
  }
}
