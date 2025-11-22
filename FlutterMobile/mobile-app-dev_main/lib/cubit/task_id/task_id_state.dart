part of 'task_id_cubit.dart';

@immutable
sealed class TaskIdState {}

final class TaskIdInitial extends TaskIdState {}

class TaskIdLoaded extends TaskIdState {
  final TaskIdModel? contents;
  TaskIdLoaded(this.contents);

  @override
  List<Object> get props => [contents!];
}

class TaskIdLoading extends TaskIdState {}

class TaskIdLoadData extends TaskIdState {
  List<ContentItem> contentTaskItem;
  int totalRecord;
  TaskIdLoadData(this.contentTaskItem, this.totalRecord);

  @override
  List<Object> get props => [contentTaskItem, totalRecord];
}

class TaskIdError extends TaskIdState {}
