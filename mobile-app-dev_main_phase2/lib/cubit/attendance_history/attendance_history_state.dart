part of 'attendance_history_cubit.dart';

@immutable
sealed class AttendanceHistoryState {}

final class AttendanceHistoryInitial extends AttendanceHistoryState {}

class AttendanceHistoryLoaded extends AttendanceHistoryState {
  final AttendanceHistoryModel items;
  AttendanceHistoryLoaded(this.items);

  @override
  List<Object> get props => [items];
}

class AttendanceHistoryLoading extends AttendanceHistoryState {}
