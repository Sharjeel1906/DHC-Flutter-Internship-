import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TodoProvider with ChangeNotifier {
  List<String> _todos = [];
  
  List<String> get todos => List.unmodifiable(_todos);
  
  bool get isEmpty => _todos.isEmpty;

  TodoProvider() {
    _loadTodos();
  }

  Future<void> _loadTodos() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final storedList = prefs.getStringList('my_todo_data');
      if (storedList != null) {
        _todos = storedList;
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading todos: $e');
    }
  }

  Future<void> _saveTodos() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList('my_todo_data', _todos);
    } catch (e) {
      debugPrint('Error saving todos: $e');
    }
  }

  Future<void> addTodo(String text) async {
    final trimmedText = text.trim();
    if (trimmedText.isNotEmpty) {
      _todos.add(trimmedText);
      notifyListeners();
      await _saveTodos();
    }
  }

  Future<void> deleteTodo(int index) async {
    if (index >= 0 && index < _todos.length) {
      _todos.removeAt(index);
      notifyListeners();
      await _saveTodos();
    }
  }

  Future<void> clearAll() async {
    _todos.clear();
    notifyListeners();
    await _saveTodos();
  }
}
