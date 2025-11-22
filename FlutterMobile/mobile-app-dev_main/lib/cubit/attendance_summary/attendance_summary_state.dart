part of 'attendance_summary_cubit.dart';

@immutable
sealed class AttendanceSummaryState {}

final class AttendanceSummaryInitial extends AttendanceSummaryState {}

class AttendanceSummaryLoaded extends AttendanceSummaryState {
  final Map<dynamic, dynamic> item;
  AttendanceSummaryLoaded(this.item);

  @override
  List<Object> get props => [item];
}

class AttendanceSummaryLoading extends AttendanceSummaryState {}
