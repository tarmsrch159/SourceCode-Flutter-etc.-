import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../models/leave_history_model.dart';
import '../../threads/eworkflow/eworkflow_threads.dart';

part 'leave_history_state.dart';

class LeaveHistoryCubit extends Cubit<LeaveHistoryState> {
  LeaveHistoryCubit() : super(LeaveHistoryInitial());

  late LeaveHistoryModel _leaveHistory;

  LeaveHistoryModel get leaveHistory => _leaveHistory;
  Future<void> fetchLeaveHistoryApi(params) async {
    emit(LeaveHistoryLoading());

    LeaveHistoryModel response =
        await EWorkFlowThreads().leaveHistoryThreads(params);

    print(
        "LeaveHistoryCubit::fetchLeaveHistoryApi > EWorkFlowThreads::leaveHistoryThreads > response : ${response.toJson()} ${response.runtimeType}");
    _leaveHistory = response;
    emit(LeaveHistoryLoaded(response));
  }
}
