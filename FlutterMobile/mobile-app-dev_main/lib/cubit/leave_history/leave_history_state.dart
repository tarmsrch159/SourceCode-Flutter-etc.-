part of 'leave_history_cubit.dart';

@immutable
sealed class LeaveHistoryState {}

final class LeaveHistoryInitial extends LeaveHistoryState {}

class LeaveHistoryLoaded extends LeaveHistoryState {
  final LeaveHistoryModel item;
  LeaveHistoryLoaded(this.item);

  @override
  List<Object> get props => [item];
}

class LeaveHistoryLoading extends LeaveHistoryState {}
