part of 'leave_permission_cubit.dart';

@immutable
sealed class LeavePermissionState {}

final class LeavePermissionInitial extends LeavePermissionState {}

class LeavePermissionLoaded extends LeavePermissionState {
  final LeavePermissionItem item;
  LeavePermissionLoaded(this.item);

  @override
  List<Object> get props => [item];
}

class LeavePermissionLoading extends LeavePermissionState {}
