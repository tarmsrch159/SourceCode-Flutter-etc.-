part of 'get_forms_time_attendance_cubit.dart';

@immutable
sealed class GetFormsTimeAttendanceState {}

final class GetFormsTimeAttendanceInitial extends GetFormsTimeAttendanceState {}

class GetFormsTimeAttendanceLoadData extends GetFormsTimeAttendanceState {
  GetFormsTimeAttendanceModel items;
  GetFormsTimeAttendanceLoadData(this.items);

  @override
  List<Object> get props => [items];
}

class GetFormsTimeAttendanceLoading extends GetFormsTimeAttendanceState {}

class GetFormsTimeAttendanceError extends GetFormsTimeAttendanceState {}
