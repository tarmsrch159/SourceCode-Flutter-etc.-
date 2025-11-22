part of 'leave_timeline_cubit.dart';

@immutable
sealed class LeaveTimelineState {}

final class LeaveTimelineInitial extends LeaveTimelineState {}

class LeaveTimelineLoaded extends LeaveTimelineState {
  final LeaveTimelineModel? items;
  LeaveTimelineLoaded(this.items);

  @override
  List<Object> get props => [items!];
}

class LeaveTimelineLoading extends LeaveTimelineState {}
