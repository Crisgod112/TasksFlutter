import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task_model.dart';

class TaskRemoteDataSource {
 
  static const String baseUrl = 'http://192.168.1.71:3000/api';

  final http.Client client;

  TaskRemoteDataSource({required this.client});

  Future<List<TaskModel>> getTasks() async {
    final response = await client.get(
      Uri.parse('$baseUrl/tasks'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final List<dynamic> tasksJson = jsonData['data'];
      return tasksJson.map((json) => TaskModel.fromJson(json)).toList();
    } else {
      throw Exception('Error al obtener tareas: ${response.statusCode}');
    }
  }

  Future<TaskModel> getTaskById(String id) async {
    final response = await client.get(
      Uri.parse('$baseUrl/tasks/$id'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return TaskModel.fromJson(jsonData['data']);
    } else {
      throw Exception('Error al obtener tarea: ${response.statusCode}');
    }
  }

  Future<TaskModel> createTask(TaskModel task) async {
    final response = await client.post(
      Uri.parse('$baseUrl/tasks'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'title': task.title,
        'description': task.description,
        'priority': task.priority,
        'dueDate': task.dueDate,
      }),
    );

    if (response.statusCode == 201) {
      final jsonData = json.decode(response.body);
      return TaskModel.fromJson(jsonData['data']);
    } else {
      throw Exception('Error al crear tarea: ${response.statusCode}');
    }
  }

  Future<TaskModel> updateTask(TaskModel task) async {
    final response = await client.put(
      Uri.parse('$baseUrl/tasks/${task.id}'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(task.toJson()),
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return TaskModel.fromJson(jsonData['data']);
    } else {
      throw Exception('Error al actualizar tarea: ${response.statusCode}');
    }
  }

  Future<void> deleteTask(String id) async {
    final response = await client.delete(
      Uri.parse('$baseUrl/tasks/$id'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode != 200) {
      throw Exception('Error al eliminar tarea: ${response.statusCode}');
    }
  }

  Future<Map<String, dynamic>> getStats() async {
    final response = await client.get(
      Uri.parse('$baseUrl/stats'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return jsonData['data'];
    } else {
      throw Exception('Error al obtener estadísticas: ${response.statusCode}');
    }
  }
}