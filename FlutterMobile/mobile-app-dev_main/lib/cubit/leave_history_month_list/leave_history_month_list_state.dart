part of 'leave_history_month_list_cubit.dart';

@immutable
sealed class LeaveHistoryMonthListState {}

final class LeaveHistoryMonthListInitial extends LeaveHistoryMonthListState {}

class LeaveHistoryMonthListLoaded extends LeaveHistoryMonthListState {
  final List<LeaveHistoryMonthItem> item;
  LeaveHistoryMonthListLoaded(this.item);

  @override
  List<Object> get props => [item];
}

class LeaveHistoryMonthListLoading extends LeaveHistoryMonthListState {}
