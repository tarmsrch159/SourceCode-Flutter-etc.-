part of 'time_attendance_forms_cubit.dart';

@immutable
sealed class TimeAttendanceFormsState {}

final class TimeAttendanceFormsInitial extends TimeAttendanceFormsState {}

class TimeAttendanceFormLoaded extends TimeAttendanceFormsState {
  final TimeAttendanceFormItem contents;
  TimeAttendanceFormLoaded(this.contents);

  @override
  List<Object> get props => [contents];
}

// ignore: must_be_immutable
class TimeAttendanceFormLoadData extends TimeAttendanceFormsState {
  List<TimeAttendanceFormItem> contents;
  TimeAttendanceFormLoadData(this.contents);

  @override
  List<Object> get props => [contents];
}

class TimeAttendanceFormsLoading extends TimeAttendanceFormsState {}

class TimeAttendanceFormsError extends TimeAttendanceFormsState {}
