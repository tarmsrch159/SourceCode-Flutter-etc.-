import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../models/leave_type_model.dart';
import '../../threads/eworkflow/eworkflow_threads.dart';

part 'leave_type_state.dart';

class LeaveTypeCubit extends Cubit<LeaveTypeState> {
  LeaveTypeCubit() : super(LeaveTypeInitial());

  List<LeaveTypeItem>? _leaveType = [];

  List<LeaveTypeItem>? get leaveType => _leaveType;

  Future<void> fetchLeaveTypeApi() async {
    emit(LeaveTypeLoading());

    // * Fetch threads.
    List<LeaveTypeItem>? response = await EWorkFlowThreads().leaveTypeThreads();
    _leaveType = response;
    print(
        "fetchLeaveTypeApi::fetchLeaveTypeApi -> fetch response : ${response} ${response.runtimeType}");

    emit(LeaveTypeLoaded(response));
  }
}
