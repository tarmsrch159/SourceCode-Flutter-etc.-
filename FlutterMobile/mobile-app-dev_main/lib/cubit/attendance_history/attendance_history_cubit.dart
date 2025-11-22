import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../models/attendance_history_model.dart';
import '../../threads/eworkflow/eworkflow_threads.dart';

part 'attendance_history_state.dart';

class AttendanceHistoryCubit extends Cubit<AttendanceHistoryState> {
  AttendanceHistoryCubit() : super(AttendanceHistoryInitial());

  Future<void> fetchAttendanceHistoryApi(startData, endDate) async {
    emit(AttendanceHistoryLoading());

    AttendanceHistoryModel response =
        await EWorkFlowThreads().attendanceHistoryThreads(startData, endDate);

    // print(
    //     "LeaveHistoryCubit::fetchLeaveHistoryApi > EWorkFlowThreads::nineBoxIdThreads > response : ${response.toJson()} ${response.runtimeType}");

    emit(AttendanceHistoryLoaded(response));
  }
}
