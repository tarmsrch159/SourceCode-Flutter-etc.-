part of 'leave_cubit.dart';

@immutable
sealed class LeaveState {}

final class LeaveInitial extends LeaveState {}

class LeaveLoaded extends LeaveState {
  final LeaveModel contents;
  LeaveLoaded(this.contents);

  @override
  List<Object> get props => [contents];
}

class LeaveLoadData extends LeaveState {
  List<LeaveItem> contentsLeave;
  LeaveLoadData(this.contentsLeave);

  @override
  List<Object> get props => [contentsLeave];
}

class LeaveLoading extends LeaveState {}

class LeaveParams extends LeaveState {
  Map<dynamic, dynamic> paramData;
  LeaveParams(this.paramData);

  @override
  List<Object> get props => [paramData];
}

class LeaveError extends LeaveState {}
