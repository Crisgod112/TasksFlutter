import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/task_remote_datasource.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  final TaskRemoteDataSource remoteDataSource;

  TaskRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Task>> getTasks() async {
    try {
      return await remoteDataSource.getTasks();
    } catch (e) {
      throw Exception('Error en repositorio: $e');
    }
  }

  @override
  Future<Task> getTaskById(String id) async {
    try {
      return await remoteDataSource.getTaskById(id);
    } catch (e) {
      throw Exception('Error en repositorio: $e');
    }
  }

  @override
  Future<Task> createTask(Task task) async {
    try {
      final taskModel = TaskModel.fromEntity(task);
      return await remoteDataSource.createTask(taskModel);
    } catch (e) {
      throw Exception('Error en repositorio: $e');
    }
  }

  @override
  Future<Task> updateTask(Task task) async {
    try {
      final taskModel = TaskModel.fromEntity(task);
      return await remoteDataSource.updateTask(taskModel);
    } catch (e) {
      throw Exception('Error en repositorio: $e');
    }
  }

  @override
  Future<void> deleteTask(String id) async {
    try {
      await remoteDataSource.deleteTask(id);
    } catch (e) {
      throw Exception('Error en repositorio: $e');
    }
  }

  @override
  Future<Map<String, dynamic>> getStats() async {
    try {
      return await remoteDataSource.getStats();
    } catch (e) {
      throw Exception('Error en repositorio: $e');
    }
  }
}