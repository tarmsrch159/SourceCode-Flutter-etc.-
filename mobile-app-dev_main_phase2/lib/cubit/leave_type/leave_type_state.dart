part of 'leave_type_cubit.dart';

@immutable
sealed class LeaveTypeState {}

final class LeaveTypeInitial extends LeaveTypeState {}

class LeaveTypeLoaded extends LeaveTypeState {
  final List<LeaveTypeItem>? items;
  LeaveTypeLoaded(this.items);

  @override
  List<Object> get props => [items!];
}

class LeaveTypeLoading extends LeaveTypeState {}
