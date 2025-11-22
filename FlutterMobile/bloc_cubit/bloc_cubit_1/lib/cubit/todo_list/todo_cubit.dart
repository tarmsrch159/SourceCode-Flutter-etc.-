// import 'package:bloc/bloc.dart';
// import 'package:equatable/equatable.dart';
// // import 'package:emitters/emitters.dart'; // Import for Emitters package

// part 'todo_cubit_state.dart';

// class TodoCubit extends Cubit<TodoState> {
//   TodoCubit() : super(const TodoState(todos: []));

//   void addTodo(String text) {
//     final newTodos = List.of(state.todos)..add(TodoItem(text: text));
//     emit(TodoState(todos: newTodos));
//   }

//   void toggleTodo(TodoItem todo) {
//     final newTodos = state.todos.map((item) => item.id == todo.id ? todo.copyWith(completed: !todo.completed) : item).toList();
//     emit(TodoState(todos: newTodos));
//   }

//   void deleteTodo(TodoItem todo) {
//     final newTodos = state.todos.where((item) => item.id != todo.id).toList();
//     emit(TodoState(todos: newTodos));
//   }
// }
