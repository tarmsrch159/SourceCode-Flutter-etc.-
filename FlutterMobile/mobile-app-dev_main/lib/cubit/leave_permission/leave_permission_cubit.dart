import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../models/leave_permission_model.dart';
import '../../threads/eworkflow/eworkflow_threads.dart';

part 'leave_permission_state.dart';

class LeavePermissionCubit extends Cubit<LeavePermissionState> {
  LeavePermissionCubit() : super(LeavePermissionInitial());

  late LeavePermissionItem _leavePermissionItem;

  LeavePermissionItem get leavePermissionItem => _leavePermissionItem;

  Future<void> fetchLeavePermissionApi(params) async {
    emit(LeavePermissionLoading());

    LeavePermissionItem response =
        await EWorkFlowThreads().leavePermissionThreads(params);

    print(
        "LeavePermissionCubit::fetchLeavePermissionApi -> fetch response : ${response} ${response.runtimeType}");
    _leavePermissionItem = response;
    print(
        "LeavePermissionCubit::fetchLeavePermissionApi -> fetch _leavePermissionItem : ${_leavePermissionItem} ");
    emit(LeavePermissionLoaded(response));
  }
}
