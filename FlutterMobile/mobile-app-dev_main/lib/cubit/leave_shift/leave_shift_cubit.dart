import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../models/leave_shift_model.dart';
import '../../threads/eworkflow/eworkflow_threads.dart';

part 'leave_shift_state.dart';

class LeaveShiftCubit extends Cubit<LeaveShiftState> {
  LeaveShiftCubit() : super(LeaveShiftInitial());

  // LeaveShiftItem leaveShiftX;
  LeaveShiftItem _leaveShiftData = LeaveShiftItem();

  LeaveShiftItem get leaveShiftData => _leaveShiftData;
  Future<void> fetchLeaveShiftApi({startDate, endDate}) async {
    emit(LeaveShiftLoading());

    LeaveShiftItem response = await EWorkFlowThreads()
        .leaveShiftThreads(startDate: startDate, endDate: endDate);
    _leaveShiftData = response;
    print(
        "LeavePermissionCubit::fetchLeaveShiftApi -> fetch _leaveShiftData : ${_leaveShiftData}");
    print(
        "LeavePermissionCubit::fetchLeaveShiftApi -> fetch response : ${response} ${response.runtimeType}");

    emit(LeaveShiftLoaded(response));
  }
}
