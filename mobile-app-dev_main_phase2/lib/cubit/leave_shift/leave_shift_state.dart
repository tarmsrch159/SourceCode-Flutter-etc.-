part of 'leave_shift_cubit.dart';

@immutable
sealed class LeaveShiftState {}

final class LeaveShiftInitial extends LeaveShiftState {}

class LeaveShiftLoaded extends LeaveShiftState {
  final LeaveShiftItem item;
  LeaveShiftLoaded(this.item);

  @override
  List<Object> get props => [item];
}

class LeaveShiftLoading extends LeaveShiftState {}
