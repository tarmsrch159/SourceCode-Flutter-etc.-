import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../threads/eworkflow/eworkflow_threads.dart';

part 'attendance_summary_state.dart';

class AttendanceSummaryCubit extends Cubit<AttendanceSummaryState> {
  AttendanceSummaryCubit() : super(AttendanceSummaryInitial());

  Future<void> fetchAttendanceSummaryApi(month, year) async {
    emit(AttendanceSummaryLoading());

    var response =
        await EWorkFlowThreads().attendanceSummaryThreads(month, year);
    print(
        "AttendanceSummaryCubit::fetchAttendanceSummaryApi -> fetch taskList response : ${response}");

    emit(AttendanceSummaryLoaded(response));
  }
}
