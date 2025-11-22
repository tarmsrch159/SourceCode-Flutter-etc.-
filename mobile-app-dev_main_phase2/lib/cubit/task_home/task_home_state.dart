part of 'task_home_cubit.dart';

@immutable
class TaskHomeState {}

class TaskHomeInitial extends TaskHomeState {}

class TaskHomeLoaded extends TaskHomeState {
  final List<dynamic> list;
  TaskHomeLoaded(this.list);

  @override
  List<Object> get props => [list];
}

class TaskHomeLoading extends TaskHomeState {}

class TaskHomeError extends TaskHomeState {}
