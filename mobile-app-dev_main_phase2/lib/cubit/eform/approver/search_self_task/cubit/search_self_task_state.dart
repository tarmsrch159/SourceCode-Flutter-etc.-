part of 'search_self_task_cubit.dart';

@immutable
sealed class SearchSelfTaskState {}

final class SearchSelfTaskInitial extends SearchSelfTaskState {}

// ignore: must_be_immutable
class SearchSelfTaskLoadedData extends SearchSelfTaskState {
  List<ItemSelfTask> contents;
  int totalItemCount;
  SearchSelfTaskLoadedData(this.contents, this.totalItemCount);

  @override
  List<Object> get props => [contents];
}

class SearchSelfTaskLoading extends SearchSelfTaskState {}

class SearchSelfTaskError extends SearchSelfTaskState {}
